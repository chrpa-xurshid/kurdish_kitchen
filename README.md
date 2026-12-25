# Kurdish Kitchen

*Bi xêr hatî! / بەخێربێیت!*

A cozy, child-friendly 2D cartoon Kurdish cooking and restaurant management game built with **Flutter** (Web, Android, iOS).

## Current Status: Phase 4 Complete

- Modular architecture: `core`, `features`, `models`, `services`, `game`, `shared`, `assets`
- Custom 2D cartoon backgrounds, mascot chef, dish illustrations, and UI icons
- Synthesized friendly looping background music & 10 tactile SFX (including chop, stir, sizzle, pour, bell)
- Responsive Home Screen (mobile, tablet, desktop)
- **Phase 2 Chef Wardrobe Studio**: Live animated cel-shaded 2D Kurdish chef avatar (`CustomPainter`) with outfits, headwear, sashes (`Piştwên`), aprons, cooking tools, presets, **Surprise!** randomizer, and Home Screen sync
- **Phase 3 Restaurant Environment & Kitchen Design**: Interactive 2D Open Kitchen & Dining Hall scene with 9 bilingual stations, steam & lantern halos, walking chef, and Morning/Sunset/Evening lighting toggle
- **Phase 4 Kurdish Cooking Studio**:
  - 3 fully playable 4-step traditional Kurdish recipes: **Kurdish Dolma (`دۆڵمە`)**, **Sweet Kurdish Tea (`چای کوردی`)**, and **Kurdish Kebab Platter (`کەبابی کوردی`)**
  - Dynamic 2D cartoon cooking art reacting to every tap (washing bubbles, stirring rice & herbs, filling the copper pot, simmering with lemon steam, pouring ruby çay, skewering & grilling kebabs, plating on nan)
  - Child-friendly zero-burn positive gameplay, bilingual step instructions, celebration screen, persisted **coins** & **dishes cooked** counter, and **bonus star every 3 dishes**
- Connected screens:
  - **Play** → Restaurant Scene, Traditional Kurdish Recipes & Adventure Roadmap
  - **Dress Up** → Phase 2 Chef Wardrobe Studio
  - **Shop** → Upgrade Shop preview with category filters
  - **Settings** → Persisted audio controls, Gentle Motion toggle, and Child-Safe Promise

## Running Locally in VS Code

1. Clone this repository:
   ```bash
   git clone https://github.com/chrpa-xurshid/kurdish_kitchen.git
   cd kurdish_kitchen
   ```
2. Open the folder in **VS Code** (with the **Flutter** & **Dart** extensions installed).
3. Run:
   ```bash
   flutter pub get
   flutter run -d chrome
   ```
   Or press **F5** inside VS Code to launch.

## Verification

```bash
flutter analyze
flutter test
flutter build web --release
```

## Roadmap

1. **Phase 1:** Foundation, architecture, theme, and responsive home screen *(Done)*
2. **Phase 2:** Character design and Kurdish clothing customization *(Done)*
3. **Phase 3:** Restaurant environment and kitchen design *(Done)*
4. **Phase 4:** Cooking mechanics and traditional Kurdish recipes *(Done)*
5. **Phase 5:** Customer orders, serving, and rewards
6. **Phase 6:** Restaurant upgrades and progression
7. **Phase 7:** Testing, optimization, and Web deployment
8. **Phase 8:** Android and iOS launch
