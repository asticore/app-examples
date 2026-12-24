#!/usr/bin/env node
import { existsSync, mkdirSync, readFileSync, readdirSync, rmSync, writeFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const CHECK = process.argv.includes('--check');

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
      platforms: ['android-kotlin', 'ios-swiftui'],
    },
    preview: data.preview || { layout: m.category },
    kotlin: data.kotlin,
    swift: data.swift,
  };

  outputs.set(`items/${m.slug}.json`, JSON.stringify(itemJson, null, 2) + '\n');
  outputs.set(`items/${m.slug}.kt`, data.kotlin.trim() + '\n');
  outputs.set(`items/${m.slug}.swift`, data.swift.trim() + '\n');

  catalogItems.push({
    slug: m.slug,
    kind: m.kind,
    title: m.title,
    category: m.category,
    categoryLabel: validCats[m.kind].get(m.category),
    description: m.description || '',
    tags: m.tags || [m.category],
    platforms: ['android-kotlin', 'ios-swiftui'],
    preview: data.preview || { layout: m.category },
    file: `items/${m.slug}.json`,
    kotlinFile: `items/${m.slug}.kt`,
    swiftFile: `items/${m.slug}.swift`,
  });
  libraryItems.push({
    slug: m.slug,
    kind: m.kind,
    title: m.title,
    category: validCats[m.kind].get(m.category),
    tags: m.tags || [m.category],
    platforms: ['android-kotlin', 'ios-swiftui'],
    file: `items/${m.slug}.json`,
    kotlinFile: `items/${m.slug}.kt`,
    swiftFile: `items/${m.slug}.swift`,
  });
}

const catalog = {
  name: 'App Examples (Kotlin Jetpack Compose + SwiftUI)',
  schemaVersion: 1,
  platforms: ['android-kotlin', 'ios-swiftui'],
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
