# App Examples (Kotlin + SwiftUI)

Native mobile UI **sections** and **full screens**, where **every single example includes both Android (Kotlin / Jetpack Compose) and Apple (iOS / SwiftUI)**.

- **Portal:** https://asticore.github.io/app-examples/
- **Dual OS preview:** Toggle **Android (Kotlin)**, **iOS (SwiftUI)**, or **Side-by-side** with live palette and Light/Dark switching.
- **Native code:** Ready-to-pull `.kt` (Jetpack Compose / Material 3) and `.swift` (SwiftUI / Apple HIG) files plus JSON metadata.

## Structure

- `taxonomy/categories.json` — categories for `section` and `screen` templates
- `templates/` — source JSON templates (`sections/<category>/<slug>.json` and `screens/<category>/<slug>.json`) containing both `kotlin` and `swift` code
- `items/` — compiled pullable outputs (`<slug>.json`, `<slug>.kt`, `<slug>.swift`)
- `library.json` / `catalog.json` — searchable manifests for CMS/app builders
- `index.html` — interactive Android + iOS live preview portal with code tabs & copy buttons

## Scripts

```bash
npm run build   # Validate Kotlin + Swift presence & compile items/, catalog.json, library.json
npm run check   # Fail if either OS version is missing or outputs are stale
```
