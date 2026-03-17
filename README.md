# HCraft — Flutter UI Library

> A collection of beautifully designed, reusable Flutter widgets you can drop into any app.

---

## Overview

HCraft is a Flutter UI component library — a set of 15 production-ready, reusable widgets published to pub.dev, with a live documentation site. Built by Humancloud.

| Layer | Path | Tech |
|-------|------|------|
| Flutter package | `packages/hcraft/` | Dart / Flutter 3.10+ |
| Example/preview app | `packages/hcraft/example/` | Flutter Web |
| Docs site | `docs/` | Astro Starlight |


**Key design decisions:**
- Zero external dependencies — only `flutter/widgets.dart`, no Material
- 5 built-in themes (default, dark, ocean, slate, rose) with configurable color scheme, border radius, spacing scale, and font family
- Custom canvas-painted spinners, HSLColor-based color manipulation, polished interaction animations

**Deployment:** Docs at [hcraft.vercel.app](https://hcraft.vercel.app) · Live previews at [hcrafts-4p9d.vercel.app](https://hcrafts-4p9d.vercel.app) · Package on [pub.dev](https://pub.dev/packages/hcraft)

---

## Project Setup

### Prerequisites

| Tool | Version | Install |
|------|---------|---------|
| Flutter SDK | 3.10+ | [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install) |
| Dart SDK | 3.10+ | Included with Flutter |
| Node.js | 18+ | [nodejs.org](https://nodejs.org) (for docs site only) |
| Git | any | [git-scm.com](https://git-scm.com) |

### Windows

```bash
# 1. Clone the repo
git clone https://github.com/humancloud/hcraft.git
cd hcraft

# 2. Install Flutter dependencies
cd packages\hcraft
flutter pub get

# 3. Run the example/preview app
cd example
flutter run -d chrome

# 4. (Optional) Run the docs site
cd ..\..\..\docs
npm install
npm run dev
# Opens at http://localhost:4321
```

### Linux / macOS

```bash
# 1. Clone the repo
git clone https://github.com/humancloud/hcraft.git
cd hcraft

# 2. Install Flutter dependencies
cd packages/hcraft
flutter pub get

# 3. Run the example/preview app
cd example
flutter run -d chrome

# 4. (Optional) Run the docs site
cd ../../../docs
npm install
npm run dev
# Opens at http://localhost:4321
```

### Verify Setup

```bash
# From packages/hcraft/
flutter test        # Run tests
flutter analyze     # Check for lint issues
```

---

## Installation

```yaml
dependencies:
  hcraft: ^1.0.0
```

Or via terminal:

```bash
flutter pub add hcraft
```

---

## Quick Start

```dart
import 'package:hcraft/hcraft.dart';

// Wrap your app with HCraftTheme
void main() {
  runApp(
    HCraftTheme(
      child: MyApp(),
    ),
  );
}

// Use any widget
HCraftButton(
  label: 'Get Started',
  variant: HCraftButtonVariant.primary,
  onPressed: () {},
)
```

---

## Project Structure

```
hcraft/
├── packages/
│   └── hcraft/                  ← Flutter package (pub.dev)
│       ├── lib/
│       │   ├── src/
│       │   │   ├── components/  ← All widget code
│       │   │   └── theme/       ← HCraft theme system
│       │   └── hcraft.dart      ← Main export file
│       ├── example/             ← Flutter example app (used for web previews)
│       └── pubspec.yaml
│
└── docs/                        ← Astro Starlight docs site
    ├── src/
    │   └── content/docs/
    │       ├── index.mdx        ← Getting Started
    │       ├── components/      ← One .mdx page per widget
    │       └── theme/           ← Theming docs
    └── astro.config.mjs
```

---

## How Widget Previews Work

The docs site embeds live, interactive Flutter widgets.

```
Build widget in Flutter
        ↓
Add widget to example app
        ↓
flutter build web
        ↓
Compiled output hosted on Vercel
        ↓
Docs page embeds it via <iframe>
        ↓
Visitor interacts with real widget in browser
```

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| Docs site | Astro Starlight |
| Widget previews | Flutter Web (iframe embed) |
| Hosting | Vercel (free) |
| Source control | GitHub |
| Package registry | pub.dev |
| CI / CD | GitHub Actions |

---

## Contributing

Contributions are welcome! Here's how to get involved:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-widget`
3. Build your widget inside `packages/hcraft/lib/src/components/`
4. Add it to the example app
5. Open a pull request

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting.

---

## License

MIT — free for personal and commercial use. See [LICENSE](LICENSE) for details.

---

## Built by [Humancloud](https://humancloud.dev)

> HCraft is the default UI foundation for all Flutter projects at Humancloud.
