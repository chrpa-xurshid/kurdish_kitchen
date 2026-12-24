import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../game/character_catalog.dart';
import '../../../models/chef_character_config.dart';
import '../../../shared/widgets/cartoon_card.dart';

/// Categories inside the Phase 2 Chef Wardrobe customizer.
enum WardrobeTab {
  presets('Presets', Icons.auto_awesome_rounded),
  look('Chef Look', Icons.face_rounded),
  outfit('Outfit', Icons.checkroom_rounded),
  sash('Sash', Icons.line_style_rounded),
  headwear('Headwear', Icons.school_rounded),
  apron('Apron', Icons.dry_cleaning_rounded),
  tool('Tool', Icons.restaurant_rounded);

  const WardrobeTab(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Interactive tabbed customization panel for traditional Kurdish outfits,
/// colors, hair, expressions, headwear, sashes, aprons, and tools.
class CustomizationPanel extends StatefulWidget {
  const CustomizationPanel({
    super.key,
    required this.config,
    required this.onChanged,
    required this.onPresetApplied,
  });

  final ChefCharacterConfig config;
  final ValueChanged<ChefCharacterConfig> onChanged;
  final ValueChanged<ChefPreset> onPresetApplied;

  @override
  State<CustomizationPanel> createState() => _CustomizationPanelState();
}

class _CustomizationPanelState extends State<CustomizationPanel> {
  WardrobeTab _activeTab = WardrobeTab.outfit;

  @override
  Widget build(BuildContext context) {
    return CartoonCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Category tab pills — wrapped so every tab is immediately visible
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tab in WardrobeTab.values)
                _TabPill(
                  tab: tab,
                  selected: _activeTab == tab,
                  onTap: () => setState(() => _activeTab = tab),
                ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTabBody(),
        ],
      ),
    );
  }

  Widget _buildTabBody() {
    final c = widget.config;
    switch (_activeTab) {
      case WardrobeTab.presets:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Traditional Kurdish Looks',
              style: AppTextStyles.label(fontSize: 16),
            ),
            const SizedBox(height: 10),
            for (final preset in CharacterCatalog.presets)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _PresetTile(
                  preset: preset,
                  onTap: () => widget.onPresetApplied(preset),
                ),
              ),
          ],
        );

      case WardrobeTab.look:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chef Name', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: CharacterCatalog.chefNames.map((name) {
                return _ChoicePill(
                  label: name,
                  selected: c.chefName == name,
                  onTap: () => widget.onChanged(c.copyWith(chefName: name)),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Skin Tone', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            _SwatchRow(
              options: CharacterCatalog.skinTones,
              selected: c.skinColor,
              onSelect: (color) =>
                  widget.onChanged(c.copyWith(skinColor: color)),
            ),
            const SizedBox(height: 16),
            Text('Hair Style', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ChefHairStyle.values.map((style) {
                return _ChoicePill(
                  label: style.label,
                  selected: c.hairStyle == style,
                  onTap: () => widget.onChanged(c.copyWith(hairStyle: style)),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Hair Color', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            _SwatchRow(
              options: CharacterCatalog.hairColors,
              selected: c.hairColor,
              onSelect: (color) =>
                  widget.onChanged(c.copyWith(hairColor: color)),
            ),
            const SizedBox(height: 16),
            Text('Expression', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ChefExpression.values.map((expr) {
                return _ChoicePill(
                  label: expr.label,
                  selected: c.expression == expr,
                  onTap: () => widget.onChanged(c.copyWith(expression: expr)),
                );
              }).toList(),
            ),
          ],
        );

      case WardrobeTab.outfit:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Traditional Kurdish Outfit Style',
              style: AppTextStyles.label(fontSize: 15),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: OutfitStyle.values.map((style) {
                return _StyleCard(
                  title: style.label,
                  subtitle: style.kurdishLabel,
                  selected: c.outfitStyle == style,
                  accent: c.outfitColor,
                  onTap: () => widget.onChanged(c.copyWith(outfitStyle: style)),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Outfit Color', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            _SwatchRow(
              options: CharacterCatalog.fabricColors,
              selected: c.outfitColor,
              onSelect: (color) =>
                  widget.onChanged(c.copyWith(outfitColor: color)),
            ),
          ],
        );

      case WardrobeTab.sash:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Waist Sash Pattern (Piştwên)',
              style: AppTextStyles.label(fontSize: 15),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: SashStyle.values.map((style) {
                return _ChoicePill(
                  label: style.label,
                  selected: c.sashStyle == style,
                  onTap: () => widget.onChanged(c.copyWith(sashStyle: style)),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Sash Color', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            _SwatchRow(
              options: CharacterCatalog.fabricColors,
              selected: c.sashColor,
              onSelect: (color) =>
                  widget.onChanged(c.copyWith(sashColor: color)),
            ),
          ],
        );

      case WardrobeTab.headwear:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Headwear Style', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: HeadwearStyle.values.map((style) {
                return _StyleCard(
                  title: style.label,
                  subtitle: style.kurdishLabel,
                  selected: c.headwearStyle == style,
                  accent: c.headwearColor,
                  onTap: () =>
                      widget.onChanged(c.copyWith(headwearStyle: style)),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Headwear Color', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 8),
            _SwatchRow(
              options: CharacterCatalog.headwearColors,
              selected: c.headwearColor,
              onSelect: (color) =>
                  widget.onChanged(c.copyWith(headwearColor: color)),
            ),
          ],
        );

      case WardrobeTab.apron:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kitchen Apron', style: AppTextStyles.label(fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ApronStyle.values.map((style) {
                return _ChoicePill(
                  label: style.label,
                  selected: c.apronStyle == style,
                  onTap: () => widget.onChanged(c.copyWith(apronStyle: style)),
                );
              }).toList(),
            ),
            if (c.apronStyle != ApronStyle.none) ...[
              const SizedBox(height: 16),
              Text('Apron Color', style: AppTextStyles.label(fontSize: 15)),
              const SizedBox(height: 8),
              _SwatchRow(
                options: CharacterCatalog.fabricColors,
                selected: c.apronColor,
                onSelect: (color) =>
                    widget.onChanged(c.copyWith(apronColor: color)),
              ),
            ],
          ],
        );

      case WardrobeTab.tool:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Favorite Cooking Tool',
              style: AppTextStyles.label(fontSize: 15),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: ChefTool.values.map((tool) {
                return _StyleCard(
                  title: tool.label,
                  subtitle: 'Held in chef hand',
                  selected: c.heldTool == tool,
                  accent: AppColors.saffron,
                  onTap: () => widget.onChanged(c.copyWith(heldTool: tool)),
                );
              }).toList(),
            ),
          ],
        );
    }
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.tab,
    required this.selected,
    required this.onTap,
  });

  final WardrobeTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.turquoise : AppColors.parchment,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.warmInk, width: 2.2),
            boxShadow: [
              BoxShadow(
                color: AppColors.warmInk.withValues(alpha: 0.22),
                offset: const Offset(0, 3),
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                tab.icon,
                size: 18,
                color: selected ? AppColors.white : AppColors.warmInk,
              ),
              const SizedBox(width: 6),
              Text(
                tab.label,
                style: AppTextStyles.label(
                  fontSize: 13.5,
                  color: selected ? AppColors.white : AppColors.warmInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.olive : AppColors.parchment,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.warmInk, width: 2.1),
          ),
          child: Text(
            label,
            style: AppTextStyles.label(
              fontSize: 13.5,
              color: selected ? AppColors.white : AppColors.warmInk,
            ),
          ),
        ),
      ),
    );
  }
}

class _StyleCard extends StatelessWidget {
  const _StyleCard({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 170,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.saffronLight.withValues(alpha: 0.55)
                : AppColors.parchment,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? AppColors.oliveDark : AppColors.warmInk,
              width: selected ? 3.0 : 2.1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 16,
                height: 36,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.warmInk, width: 1.8),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.label(fontSize: 13.5),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body(fontSize: 11.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwatchRow extends StatelessWidget {
  const _SwatchRow({
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final List<ColorSwatchOption> options;
  final Color selected;
  final ValueChanged<Color> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: options.map((opt) {
        final isSelected = opt.color.toARGB32() == selected.toARGB32();
        final isDark = opt.color.computeLuminance() < 0.45;
        return Tooltip(
          message: opt.label,
          child: GestureDetector(
            onTap: () => onSelect(opt.color),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: opt.color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.warmInk,
                    width: isSelected ? 3.5 : 2.2,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.saffron.withValues(alpha: 0.7),
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: isSelected
                    ? Icon(
                        Icons.check_rounded,
                        size: 20,
                        color: isDark ? AppColors.white : AppColors.warmInk,
                      )
                    : null,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({required this.preset, required this.onTap});

  final ChefPreset preset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = preset.config;
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: AppColors.parchment,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.warmInk, width: 2.2),
          ),
          child: Row(
            children: [
              Row(
                children: [
                  _MiniDot(color: p.outfitColor),
                  Transform.translate(
                    offset: const Offset(-6, 0),
                    child: _MiniDot(color: p.sashColor),
                  ),
                  Transform.translate(
                    offset: const Offset(-12, 0),
                    child: _MiniDot(color: p.headwearColor),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(preset.name, style: AppTextStyles.label(fontSize: 15)),
                    Text(
                      preset.kurdishTitle,
                      style: AppTextStyles.body(fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.warmInkSoft,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniDot extends StatelessWidget {
  const _MiniDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.warmInk, width: 2),
      ),
    );
  }
}
