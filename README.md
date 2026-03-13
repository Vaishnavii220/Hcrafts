# HCraft — Flutter UI Library

> A collection of beautifully designed, reusable Flutter widgets you can drop into any app.

[![pub version](https://img.shields.io/pub/v/hcraft.svg)](https://pub.dev/packages/hcraft)
[![license](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![flutter](https://img.shields.io/badge/flutter-3.0%2B-blue.svg)](https://flutter.dev)

---

## What is HCraft?

HCraft is a custom Flutter component library — 15+ production-ready widgets with full variant support, a built-in theme system, and a public documentation site where developers can browse every component, see live interactive previews, and copy-paste code directly into their apps.

**Docs site:** [hcraft.vercel.app](https://hcraft.vercel.app)  
**Package:** [pub.dev/packages/hcraft](https://pub.dev/packages/hcraft)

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

## Components

### Launch Components (v1.0)

| Component | Variants |
|-----------|----------|
| **Button** | Primary, Secondary, Outline, Ghost, Destructive, Loading |
| **Input** | Default, Disabled, Error, Password, With Icon |
| **Card** | Default, Bordered, Elevated, Clickable |
| **Badge** | Default, Success, Warning, Danger, Outline |
| **Alert** | Info, Success, Warning, Error, With Action |
| **Avatar** | Default, With Initials, With Status, Group |
| **Checkbox** | Default, Indeterminate, Disabled, With Label |
| **Switch** | Default, Disabled, With Label |
| **Select** | Default, Multi-select, Searchable, Disabled |
| **Modal** | Default, Confirmation, Fullscreen, With Form |
| **Toast** | Success, Error, Info, Warning, Action |
| **Progress** | Linear, Circular, Indeterminate |
| **Tabs** | Default, Pill, Underline |
| **Chip** | Default, Removable, Selectable, Icon |
| **Skeleton** | Text, Card, Avatar, List |

---

## Theming

HCraft includes a full theming system. Customize the entire library from one place:

```dart
HCraftTheme(
  colorScheme: HCraftColorScheme(
    primary: Color(0xFF2563EB),
    secondary: Color(0xFF64748B),
    destructive: Color(0xFFEF4444),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF9FAFB),
    border: Color(0xFFE5E7EB),
    text: Color(0xFF111827),
    textMuted: Color(0xFF6B7280),
  ),
  borderRadius: HCraftRadius.md,        // sm | md | lg | full
  fontFamily: 'Inter',
  spacing: HCraftSpacing.comfortable,
  child: MyApp(),
)
```

### Built-in Themes

| Theme | Description |
|-------|-------------|
| `HCraftTheme.default` | Clean, minimal — blue accent, works for most apps |
| `HCraftTheme.dark` | Dark background variant |
| `HCraftTheme.ocean` | Deep blue tones — fintech, productivity |
| `HCraftTheme.slate` | Neutral gray — professional, enterprise |
| `HCraftTheme.rose` | Warm pink tones — lifestyle, consumer apps |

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

The docs site embeds live, interactive Flutter widgets — not screenshots.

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

## Roadmap (v1.x)

- [ ] Date Picker & Calendar
- [ ] Data Table (sortable, paginated)
- [ ] Bottom Sheet
- [ ] Stepper / Wizard
- [ ] Search Bar with autocomplete
- [ ] Rating widget
- [ ] OTP Input
- [ ] Drag and Drop List

---

## License

MIT — free for personal and commercial use. See [LICENSE](LICENSE) for details.

---

## Built by [Humancloud](https://humancloud.dev)

> HCraft is the default UI foundation for all Flutter projects at Humancloud.
