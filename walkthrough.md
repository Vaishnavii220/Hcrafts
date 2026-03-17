# HCraft — Project Architecture Walkthrough

> A complete breakdown of how the HCraft Flutter UI library is structured, how components are created, themed, and used.

---

## High-Level Architecture

```mermaid
graph TD
    A["hcraft.dart (main export)"] --> B["theme/theme.dart"]
    A --> C["components/components.dart"]
    B --> D["HCraftTheme"]
    B --> E["HCraftColorScheme"]
    B --> F["HCraftColors"]
    B --> G["HCraftSpacing"]
    B --> H["HCraftRadius"]
    B --> I["HCraftTypography"]
    C --> J["20 component directories"]
    J --> K["Each: barrel.dart + hcraft_*.dart"]
```

| Layer | Path | Purpose |
|-------|------|---------|
| Flutter package | `packages/hcraft/` | The publishable library |
| Example/preview app | `packages/hcraft/example/` | Live demos embedded via iframe |
| Docs site | `docs/` | Astro Starlight documentation |

**Key constraints:** Zero external dependencies — only `flutter/widgets.dart` (no Material).

---

## Export Chain

The single-import entrypoint:

```dart
import 'package:hcraft/hcraft.dart';
```

flows through a 3-layer barrel export system:

1. [hcraft.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/hcraft.dart) → exports [theme.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/theme.dart) + [components.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/components.dart)
2. [theme.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/theme.dart) → exports all 6 theme files
3. [components.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/components.dart) → exports all 20 component barrel files

Each component directory has its own barrel file (e.g. [button/button.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/button/button.dart)) that re-exports the implementation file (e.g. [hcraft_button.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/button/hcraft_button.dart)).

---

## Theme System

The theme uses Flutter's **`InheritedWidget`** pattern with no Material dependency.

### Core Classes

| Class | File | Role |
|-------|------|------|
| [HCraftThemeData](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart#9-63) | [hcraft_theme.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart) | Bundles all theme config |
| [HCraftTheme](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart#73-156) | Same file | `StatelessWidget` that provides theme to widget tree |
| [_HCraftInheritedTheme](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart#157-170) | Same file (private) | The actual `InheritedWidget` under the hood |

### Theme Properties

[HCraftThemeData](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart#9-63) bundles:

| Property | Type | Default |
|----------|------|---------|
| `colorScheme` | [HCraftColorScheme](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_color_scheme.dart#4-107) | `defaultScheme` (blue accent) |
| `borderRadius` | `double` | `HCraftRadius.md` (8px) |
| `fontFamily` | `String?` | `null` (Inter via typography) |
| `spacing` | [HCraftSpacing](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_spacing.dart#2-35) | `comfortable` (1.0× scale) |
| `typography` | [HCraftTypography](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_typography.dart#9-39) | Auto-created from `fontFamily` |

### 5 Built-in Themes

Created via named constructors or static fields:

| Theme | Constructor | Color Vibe |
|-------|------------|------------|
| Default | [HCraftTheme(child:)](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart#73-156) | Blue accent, white bg |
| Dark | `HCraftTheme.dark(child:)` | Dark navy bg |
| Ocean | `HCraftTheme.ocean(child:)` | Deep blue, fintech |
| Slate | `HCraftTheme.slate(child:)` | Neutral gray, enterprise |
| Rose | `HCraftTheme.rose(child:)` | Warm pink, lifestyle |

### Accessing the Theme

```dart
final theme = HCraftTheme.of(context);
final colors = theme.colorScheme;
final typo = theme.typography;
```

### Color System — Two Layers

**1. [HCraftColorScheme](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_color_scheme.dart#4-107)** — 8 semantic color slots per theme:

`primary`, `secondary`, `destructive`, `background`, `surface`, `border`, `text`, `textMuted`

**2. [HCraftColors](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_colors.dart#10-79)** — Static design-token palette (theme-independent):

- **Brand swatches**: `primary`, `secondary`, `tertiary`, `grey` (100–700 maps)
- **Status**: `red`, `amber`, `teal`, `green`, `blue`, `purple`, `neutral`, `designation` (each with `solid/light/foreground/border`)
- **Semantic tokens**: `text.*` (primary, dark, ink, body, subtle, nav, muted, disabled…), `border.*` (primary, subtle), `surface.*` (disabled, hover, muted, input, avatar…)
- **Primitives**: `white`, `black`, `transparent`, `shadow`

### Typography

[hcraft_typography.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_typography.dart): **7 size levels × 6 weight variants**

| Level | Font Size | Line Height |
|-------|-----------|-------------|
| `h1` | 36px | 40px |
| `h2` | 30px | 36px |
| `h3` | 24px | 32px |
| `h4` | 20px | 28px |
| `body` | 16px | 24px |
| `small` | 14px | 20px |
| `caption` | 12px | 16px |

Each level provides: `extraBold` (w800), `bold` (w700), `semiBold` (w600), `medium` (w500), `regular` (w400), `light` (w300).

Usage: `theme.typography.body.semiBold` → `TextStyle`

### Spacing

[hcraft_spacing.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_spacing.dart): Scale-based system with 3 presets:

| Preset | Scale | `xs` | `sm` | [md](file:///c:/Users/User/Hcrafts/README.md) | `lg (16)` | `xl` | `xxl` |
|--------|-------|------|------|------|-----------|------|-------|
| `compact` | 0[.75× | 3 | 6 | 9 | 12 | 18 | 24 |
| `comfortable` | 1.0× | 4 | 8 | 12 | 16 | 24 | 32 |
| `spacious` | 1.5× | 6 | 12 | 18 | 24 | 36 | 48 |

### Radius

[hcraft_radius.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_radius.dart): `sm` (4), [md](file:///c:/Users/User/Hcrafts/README.md) (8), `lg` (12), `full` (9999 — pill).

---

## Component Architecture

### Directory Convention

Every component follows this exact pattern:

```
components/
├── button/
│   ├── button.dart          ← barrel (just: export 'hcraft_button.dart';)
│   └── hcraft_button.dart   ← implementation
├── card/
│   ├── card.dart
│   └── hcraft_kpi_card.dart
└── ... (20 total directories)
```

### All 20 Components

| Component | Directory | Key Widget Class |
|-----------|-----------|-----------------|
| Accordion | `accordion/` | [HCraftAccordion](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/accordion/hcraft_accordion.dart#16-33), [HCraftAccordionGroup](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/accordion/hcraft_accordion.dart#189-213) |
| Alert | `alert/` | `HCraftAlert` |
| Avatar | `avatar/` | `HCraftAvatar` |
| Badge | `badge/` | `HCraftBadge` |
| Button | `button/` | [HCraftButton](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/button/hcraft_button.dart#24-49) |
| Calendar | `calendar/` | `HCraftCalendar` |
| Card | `card/` | [HCraftKpiCard](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/card/hcraft_kpi_card.dart#15-101) |
| Checkbox | `checkbox/` | `HCraftCheckbox` |
| Chip | `chip/` | `HCraftChip` |
| Dropdown | `dropdown/` | `HCraftDropdown` |
| File Input | `file_input/` | `HCraftFileInput` |
| Header | `header/` | `HCraftHeader` |
| Input | `input/` | `HCraftInput` |
| Modal | `modal/` | `HCraftModal` |
| Pagination | `pagination/` | `HCraftPagination` |
| Progress | `progress/` | `HCraftProgress` |
| Skeleton | `skeleton/` | `HCraftSkeleton` |
| Switch | `switch_toggle/` | `HCraftSwitch` |
| Tabs | `tabs/` | `HCraftTabs` |
| Toast | `toast/` | `HCraftToast` |

### How a Component is Built — Pattern

Using **Button** as a reference ([hcraft_button.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/button/hcraft_button.dart)):

**1. Imports** — only `flutter/widgets.dart` + internal theme files:
```dart
import 'package:flutter/widgets.dart';
import '../../theme/hcraft_theme.dart';
import '../../theme/hcraft_color_scheme.dart';
import '../../utils/animated_builder.dart';
```

**2. Enums for variants/sizes:**
```dart
enum HCraftButtonVariant { primary, secondary, outline, ghost, destructive }
enum HCraftButtonSize { sm, md, lg }
```

**3. StatefulWidget with animation mixin:**
```dart
class HCraftButton extends StatefulWidget { ... }

class _HCraftButtonState extends State<HCraftButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _hovering = false;
  bool _pressing = false;
```

**4. Theme resolution in [build()](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/accordion/hcraft_accordion.dart#78-177):**
```dart
final theme = HCraftTheme.of(context);
final style = _resolveStyle(theme.colorScheme);
final radius = BorderRadius.circular(theme.borderRadius);
```

**5. Interaction handling** — `MouseRegion` for hover + `GestureDetector` for taps (no Material `InkWell`):
```dart
MouseRegion(
  cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
  onEnter: (_) => setState(() => _hovering = true),
  onExit: (_) => setState(() => _hovering = false),
  child: GestureDetector(
    onTapDown: _handleTapDown,
    onTapUp: _handleTapUp,
    onTapCancel: _handleTapCancel,
    onTap: _enabled ? widget.onPressed : null,
```

**6. Animations** — `AnimatedContainer` and scale transforms via [HCraftAnimatedBuilder](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/utils/animated_builder.dart#4-25):
```dart
HCraftAnimatedBuilder(
  animation: _scaleAnimation,
  builder: (context, child) =>
    Transform.scale(scale: _scaleAnimation.value, child: child),
```

**7. Custom painting** — Icons/spinners use `CustomPainter` instead of Material icons:
```dart
class _SpinnerPainter extends CustomPainter { ... }
class _ChevronDownPainter extends CustomPainter { ... }
```

**8. HSL-based color manipulation** for hover/darken states:
```dart
Color _darken(Color color, double amount) {
  final hsl = HSLColor.fromColor(color);
  return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
}
```

### Simpler Components (StatelessWidget)

Some components like [HCraftKpiCard](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/card/hcraft_kpi_card.dart#15-101) are simpler `StatelessWidget`s:
```dart
class HCraftKpiCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = HCraftTheme.of(context);
    final typo = theme.typography;
    // Uses HCraftColors.* for static tokens
    // Uses theme.typography.* for text styles
  }
}
```

---

## Utilities

Only one utility — [animated_builder.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/utils/animated_builder.dart):

[HCraftAnimatedBuilder](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/utils/animated_builder.dart#4-25) wraps `ListenableBuilder` for cleaner animated widget building. Used by Button, Accordion, and other animated components.

---

## Example App & Previews

### App structure

- [main.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/example/lib/main.dart) — Uses `WidgetsApp` (not `MaterialApp`), wraps with `HCraftToastOverlay` + [HCraftTheme](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/theme/hcraft_theme.dart#73-156), defines routes
- [gallery.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/example/lib/gallery.dart) — Landing page listing all 20 components as [HCraftButton](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/button/hcraft_button.dart#24-49) links
- `previews/` — 20 individual preview files + [preview_scaffold.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/example/lib/previews/preview_scaffold.dart)

### Route mapping

Each component has a named route (`/button`, `/accordion`, etc.) pointing to a preview widget.

### How previews are deployed

```
Flutter widget → example app → flutter build web → Vercel → iframe in docs site
```

---

## How to Add a New Component

Based on the patterns observed:

1. **Create directory**: `lib/src/components/my_widget/`
2. **Create barrel file**: `my_widget.dart` → `export 'hcraft_my_widget.dart';`
3. **Implement widget** in `hcraft_my_widget.dart`:
   - Import only `flutter/widgets.dart` + internal theme files
   - Use `HCraftTheme.of(context)` for theme access
   - Use `HCraftColors.*` for static design tokens
   - Use `SingleTickerProviderStateMixin` for animations
   - Use `CustomPainter` for icons (no Material dependency)
4. **Register** in [components.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/lib/src/components/components.dart): `export 'my_widget/my_widget.dart';`
5. **Create preview** in `example/lib/previews/my_widget_preview.dart`
6. **Add route** in [example/lib/main.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/example/lib/main.dart)
7. **Update gallery** in [example/lib/gallery.dart](file:///c:/Users/User/Hcrafts/hcraft/packages/hcraft/example/lib/gallery.dart)
