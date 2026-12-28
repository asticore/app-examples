# App Examples — Roadmap & Future Tasks

> Backlog for turning `app-examples` into a full visual App + Database + Backend Studio powered by a conversational AI co-builder.

---

## 1. Drag-and-Drop Mobile App Designer
- [ ] Canvas workspace with live Android (Material 3) & Apple (SwiftUI) side-by-side phone frames
- [ ] Drag-and-drop palette pulling directly from `app-examples` `sections` and `screens`
- [ ] Property inspector for theme tokens (`primary`, `accent`, `secondary`, Light/Dark), spacing, typography, and copy
- [ ] Multi-screen navigation graph editor (tab bars, stacks, modals/sheets, deep links)
- [ ] Live 1-click export bundle: **Android (Kotlin / Jetpack Compose)**, **Apple (SwiftUI)**, **JSON**, and **HTML**

## 2. Drag-and-Drop Database Table & Schema Designer
- [ ] Visual ERD canvas for creating tables, columns, primary/foreign keys, indexes, and relations (`1:1`, `1:N`, `M:N`)
- [ ] Field presets (UUID, timestamps, enum status, JSONB, encrypted PII, soft delete)
- [ ] Auto-generate SQL migrations (Postgres / SQLite), Prisma/Drizzle schemas, and seed fixtures
- [ ] Direct binding from table columns to `app-examples` list/card/form fields

## 3. Drag-and-Drop Backend Script & API Designer
- [ ] Visual flow builder for REST / RPC endpoints, auth guards, validation rules, webhooks, and scheduled cron jobs
- [ ] Drag-and-drop action blocks: query/insert table, call external API, send `email-examples` template, emit push notification
- [ ] Export clean TypeScript / Node / Python handler code with typed request/response contracts

## 4. Connected Conversational AI Co-Builder
- [ ] Connect AI assistant that reads `app-examples` (Kotlin/SwiftUI/HTML), `engage-examples`, and `email-examples` catalogs as grounding examples
- [ ] **Interactive Question-First Mode:** AI interviews the user with targeted clarifying questions (target platforms, auth method, core entities, monetization, tone) before generating
- [ ] Co-builds screens, database tables, and backend scripts together from natural language + selected reference templates
- [ ] Diff & preview mode: user can accept, tweak via drag-and-drop, or ask the AI to revise individual components
