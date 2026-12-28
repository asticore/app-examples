#!/usr/bin/env node
import { createHash } from 'node:crypto';
import { existsSync, mkdirSync, readFileSync, readdirSync, rmSync, writeFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const CHECK = process.argv.includes('--check');

function escHtml(s = '') {
  return String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
}

function collectFiles(dir, out = []) {
  if (!existsSync(dir)) return out;
  for (const name of readdirSync(dir)) {
    const fp = join(dir, name);
    const entries = (() => { try { return readdirSync(fp); } catch { return null; } })();
    if (entries) collectFiles(fp, out);
    else if (name.endsWith('.json')) out.push(fp);
  }
  return out;
}

function wrapStandaloneHtml(bodyHtml, title, opts = {}) {
  const safeTitle = escHtml(title);
  if (bodyHtml.trim().toLowerCase().startsWith('<!doctype')) return bodyHtml.trim();
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>${safeTitle}</title>
  <style>
    :root { --ap-primary: #4f46e5; --ap-accent: #f59e0b; --ap-secondary: #0891b2; --ap-bg: #f4f6f8; --ap-surface: #ffffff; --ap-surface2: #eef2ff; --ap-text: #111827; --ap-muted: #64748b; --ap-border: #e2e8f0; }
    * { box-sizing: border-box; }
    body { margin: 0; padding: 18px; background: var(--ap-bg); color: var(--ap-text); font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; display: flex; justify-content: center; }
    .ap-phone { width: 100%; max-width: 390px; background: var(--ap-surface); border: 1px solid var(--ap-border); border-radius: 24px; padding: 16px; box-shadow: 0 12px 32px rgba(15,23,42,.08); }
    .ap-pill { display: inline-block; padding: 3px 9px; border-radius: 999px; font-size: 11px; font-weight: 700; background: var(--ap-surface2); color: var(--ap-primary); }
    .ap-btn { display: inline-block; padding: 10px 16px; border-radius: 10px; background: var(--ap-primary); color: #fff; font-size: 13px; font-weight: 700; text-decoration: none; text-align: center; }
    .ap-card { border: 1px solid var(--ap-border); border-radius: 14px; padding: 12px; margin-top: 10px; background: var(--ap-surface); }
    .ap-muted { color: var(--ap-muted); font-size: 12px; }
    ${opts.extraCss || ''}
  </style>
</head>
<body>
  <div class="ap-phone">
${bodyHtml}
  </div>
</body>
</html>`;
}

function defaultBodyHtml(m, preview) {
  const badge = escHtml(preview.badge || m.category.toUpperCase());
  const headline = escHtml(preview.headline || m.title);
  const subtitle = escHtml(preview.subtitle || m.description || '');
  const primaryAction = escHtml(preview.cta || 'Continue');
  const rows = Array.isArray(preview.rows) ? preview.rows : [
    [m.kind === 'screen' ? 'Screen Layout' : 'Section Block', m.category],
    ['Platforms', 'Android (Compose) · iOS (SwiftUI)'],
  ];
  const rowsHtml = rows.map(([k, v]) =>
    `<div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid var(--ap-border);font-size:13px;"><span style="color:var(--ap-muted);">${escHtml(k)}</span><strong>${escHtml(v)}</strong></div>`
  ).join('\n      ');
  return `    <span class="ap-pill">${badge}</span>
    <h2 style="margin:10px 0 4px 0;font-size:19px;">${headline}</h2>
    <p class="ap-muted" style="margin:0 0 12px 0;">${subtitle}</p>
    <div class="ap-card">
      ${rowsHtml}
    </div>
    <div style="margin-top:14px;"><a class="ap-btn" style="width:100%;" href="#action">${primaryAction}</a></div>`;
}

const taxonomy = JSON.parse(readFileSync(join(ROOT, 'taxonomy/categories.json'), 'utf8'));
const validCats = {
  section: new Map(taxonomy.sections.map((c) => [c.id, c.label])),
  screen: new Map(taxonomy.screens.map((c) => [c.id, c.label])),
};

const files = collectFiles(join(ROOT, 'templates')).sort();
const errors = [];
const outputs = new Map();
const catalogItems = [];
const libraryItems = [];
const seenSlugs = new Set();
const seenHashes = new Map();

for (const fp of files) {
  const data = JSON.parse(readFileSync(fp, 'utf8'));
  const m = data.meta || {};
  if (!m.slug || !m.kind || !m.category || !m.title) {
    errors.push(`${fp}: missing required meta fields`);
    continue;
  }
  if (seenSlugs.has(m.slug)) {
    errors.push(`${m.slug}: duplicate slug`);
    continue;
  }
  seenSlugs.add(m.slug);
  if (!validCats[m.kind] || !validCats[m.kind].has(m.category)) {
    errors.push(`${m.slug}: invalid kind/category "${m.kind}/${m.category}"`);
    continue;
  }
  if (!data.kotlin || typeof data.kotlin !== 'string' || !data.kotlin.trim()) {
    errors.push(`${m.slug}: missing Kotlin (Android) code`);
    continue;
  }
  if (!data.swift || typeof data.swift !== 'string' || !data.swift.trim()) {
    errors.push(`${m.slug}: missing SwiftUI (iOS) code`);
    continue;
  }

  const sig = createHash('sha1').update(data.kotlin.trim() + '||' + data.swift.trim()).digest('hex').slice(0, 12);
  if (seenHashes.has(sig)) {
    errors.push(`${m.slug}: duplicate Kotlin+SwiftUI code matching "${seenHashes.get(sig)}"`);
    continue;
  }
  seenHashes.set(sig, m.slug);

  const preview = data.preview || { layout: m.category };
  const rawBody = typeof data.html === 'string' && data.html.trim() ? data.html.trim() : defaultBodyHtml(m, preview);
  const fullHtml = wrapStandaloneHtml(rawBody, m.title);

  const itemJson = {
    format: 'app-template',
    schemaVersion: 1,
    kind: m.kind,
    meta: {
      slug: m.slug,
      title: m.title,
      category: m.category,
      categoryLabel: validCats[m.kind].get(m.category),
      description: m.description || '',
      tags: m.tags || [m.category],
      platforms: ['android-kotlin', 'ios-swiftui', 'web-html'],
    },
    preview,
    kotlin: data.kotlin.trim(),
    swift: data.swift.trim(),
    html: fullHtml,
  };

  outputs.set(`items/${m.slug}.json`, JSON.stringify(itemJson, null, 2) + '\n');
  outputs.set(`items/${m.slug}.kt`, data.kotlin.trim() + '\n');
  outputs.set(`items/${m.slug}.swift`, data.swift.trim() + '\n');
  outputs.set(`items/${m.slug}.html`, fullHtml + '\n');

  catalogItems.push({
    slug: m.slug,
    kind: m.kind,
    title: m.title,
    category: m.category,
    categoryLabel: validCats[m.kind].get(m.category),
    description: m.description || '',
    tags: m.tags || [m.category],
    platforms: ['android-kotlin', 'ios-swiftui', 'web-html'],
    preview,
    file: `items/${m.slug}.json`,
    kotlinFile: `items/${m.slug}.kt`,
    swiftFile: `items/${m.slug}.swift`,
    htmlFile: `items/${m.slug}.html`,
  });
  libraryItems.push({
    slug: m.slug,
    kind: m.kind,
    title: m.title,
    category: validCats[m.kind].get(m.category),
    tags: m.tags || [m.category],
    platforms: ['android-kotlin', 'ios-swiftui', 'web-html'],
    file: `items/${m.slug}.json`,
    kotlinFile: `items/${m.slug}.kt`,
    swiftFile: `items/${m.slug}.swift`,
    htmlFile: `items/${m.slug}.html`,
  });
}

const orderOf = (kind) => (kind === 'section' ? taxonomy.sections : taxonomy.screens).map((c) => c.id);
catalogItems.sort((a, b) => {
  if (a.kind !== b.kind) return a.kind === 'section' ? -1 : 1;
  const ord = orderOf(a.kind);
  const d = ord.indexOf(a.category) - ord.indexOf(b.category);
  return d || a.title.localeCompare(b.title);
});
libraryItems.sort((a, b) => {
  if (a.kind !== b.kind) return a.kind === 'section' ? -1 : 1;
  return a.category.localeCompare(b.category) || a.title.localeCompare(b.title);
});

const catalog = {
  name: 'App Examples (Android Kotlin + Apple SwiftUI + JSON + HTML)',
  schemaVersion: 1,
  platforms: ['android-kotlin', 'ios-swiftui', 'web-html'],
  categories: {
    sections: taxonomy.sections.map((c) => ({ ...c, count: catalogItems.filter((i) => i.kind === 'section' && i.category === c.id).length })),
    screens: taxonomy.screens.map((c) => ({ ...c, count: catalogItems.filter((i) => i.kind === 'screen' && i.category === c.id).length })),
  },
  items: catalogItems,
};
const library = {
  format: 'app-library',
  schemaVersion: 1,
  name: catalog.name,
  items: libraryItems,
};

outputs.set('catalog.json', JSON.stringify(catalog, null, 2) + '\n');
outputs.set('library.json', JSON.stringify(library, null, 2) + '\n');

for (const e of errors) console.error('error', e);

const stale = [];
if (CHECK) {
  for (const [rel, text] of outputs) {
    const abs = join(ROOT, rel);
    if (!existsSync(abs) || readFileSync(abs, 'utf8') !== text) stale.push(rel);
  }
  for (const s of stale) console.error('stale', s);
} else if (!errors.length) {
  if (existsSync(join(ROOT, 'items'))) rmSync(join(ROOT, 'items'), { recursive: true, force: true });
  mkdirSync(join(ROOT, 'items'), { recursive: true });
  for (const [rel, text] of outputs) {
    mkdirSync(dirname(join(ROOT, rel)), { recursive: true });
    writeFileSync(join(ROOT, rel), text);
  }
}

const sCount = catalogItems.filter((i) => i.kind === 'section').length;
const pCount = catalogItems.filter((i) => i.kind === 'screen').length;
console.log(`${catalogItems.length} items (${sCount} sections, ${pCount} screens), ${errors.length} errors${CHECK ? `, ${stale.length} stale` : ''}`);
process.exit(errors.length || stale.length ? 1 : 0);
