# App Examples (Kotlin + SwiftUI + JSON + HTML)

Native mobile UI **sections** and **full screens** (`122` items: `58` sections across `10` categories + `64` screens across `14` categories), where **every single example exports Android (Kotlin / Jetpack Compose), Apple (SwiftUI), JSON, and HTML**.

- **Portal:** https://asticore.github.io/app-examples/
- **Dual OS preview:** Toggle **Android (Kotlin)**, **iOS (SwiftUI)**, or **Side-by-side** with live 3-color palette and Light/Dark switching.
- **4 Export Formats:** Ready-to-pull `.kt` (Jetpack Compose / Material 3), `.swift` (SwiftUI / Apple HIG), `.html` (responsive mobile preview), and `.json` metadata.
- **Future Studio & AI Roadmap:** See [TASKS.md](TASKS.md) for the drag-and-drop mobile app designer, database table designer, backend script designer, and conversational AI co-builder backlog.

## Structure

- `taxonomy/categories.json` — `10` section categories and `14` screen categories
- `templates/` — source JSON templates (`sections/<category>/<slug>.json` and `screens/<category>/<slug>.json`)
- `items/` — compiled pullable outputs (`<slug>.json`, `<slug>.kt`, `<slug>.swift`, `<slug>.html`)
- `library.json` / `catalog.json` — searchable manifests for CMS/app builders
- `index.html` — interactive Android + iOS live preview portal with Kotlin / SwiftUI / HTML / JSON tabs & copy buttons
- `TASKS.md` — drag-and-drop designers & conversational AI co-builder roadmap

## Scripts

```bash
npm run build   # Validate Kotlin + Swift + HTML & compile items/, catalog.json, library.json
npm run check   # Fail if any OS export is missing or outputs are stale
```
