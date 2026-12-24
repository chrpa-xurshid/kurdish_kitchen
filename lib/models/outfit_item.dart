import 'package:material_ui/material_ui.dart';

/// Traditional Kurdish chef outfit palette preview for Phase 2 customization.
class OutfitItem {
  const OutfitItem({
    required this.id,
    required this.name,
    required this.kurdishTitle,
    required this.description,
    required this.primaryColor,
    required this.sashColor,
    required this.apronColor,
    this.isStarter = false,
  });

  final String id;
  final String name;
  final String kurdishTitle;
  final String description;
  final Color primaryColor;
  final Color sashColor;
  final Color apronColor;
  final bool isStarter;
}
