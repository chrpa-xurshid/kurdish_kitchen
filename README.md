# Kurdish Kitchen

*Bi xêr hatî! / بەخێربێیت!*

A cozy, child-friendly 2D cartoon Kurdish cooking and restaurant management game built with **Flutter** (Web, Android, iOS).

## Current Status: Phase 3 Complete

- Modular architecture: `core`, `features`, `models`, `services`, `game`, `shared`, `assets`
- Custom 2D cartoon backgrounds, mascot chef, dish illustrations, and UI icons
- Synthesized friendly looping background music & tactile SFX
- Responsive Home Screen (mobile, tablet, desktop)
- **Phase 2 Chef Wardrobe Studio**:
  - Live animated cel-shaded 2D Kurdish chef avatar (`CustomPainter`) with breathing, blinking, waving & hop animations
  - Traditional Kurdish outfits, headwear, sashes (`Piştwên`), aprons, cooking tools, presets, and **Surprise!** randomizer
  - Local persistence & live toggle to display your custom chef on the Home Screen
- **Phase 3 Restaurant Environment & Kitchen Design**:
  - Interactive 2D Open Kitchen & Dining Hall scene with 9 stations (Clay Oven, Dolma Stove, Çay Station, Herb & Prep Counter, Spice & Grill Corner, Serving Counter, Window Table, Cozy Family Table, Lantern & Rug Decor)
  - Custom vector station badges (no emojis), soft animated steam puffs & glowing brass lantern halos
  - Your customized Phase 2 chef smoothly walks to any station you tap and opens a bilingual English/Sorani Kurdish inspector sheet
  - Interactive **Morning Sun / Golden Sunset / Lantern Night** lighting mood toggle (persisted locally) & Serving Counter bell chime
- Connected screens:
  - **Play** → Phase 3 Restaurant Scene, Menu Preview & Adventure Roadmap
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
4. **Phase 4:** Cooking mechanics and traditional Kurdish recipes
5. **Phase 5:** Customer orders, serving, and rewards
6. **Phase 6:** Restaurant upgrades and progression
7. **Phase 7:** Testing, optimization, and Web deployment
8. **Phase 8:** Android and iOS launch
