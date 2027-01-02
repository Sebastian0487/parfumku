import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

/// Kolom cari LGDS: putih 54px, sudut `radiusField`, garis tepi tipis.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    this.fieldKey,
    this.controller,
    required this.hintText,
    this.onChanged,
    this.autofocus = false,
  });

  final Key? fieldKey;
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final rounded = OutlineInputBorder(
      borderRadius: const BorderRadius.all(
        Radius.circular(AppTokens.radiusField),
      ),
      borderSide: BorderSide(color: context.colors.line),
    );
    return TextField(
      key: fieldKey,
      controller: controller,
      autofocus: autofocus,
      onChanged: onChanged,
      style: Theme.of(context).textTheme.bodyMedium,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(Icons.search, color: context.colors.inkMuted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppTokens.spacingMd,
          vertical: 16,
        ),
        border: rounded,
        enabledBorder: rounded,
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(
            Radius.circular(AppTokens.radiusField),
          ),
          borderSide: BorderSide(color: context.colors.brandText, width: 2),
        ),
      ),
    );
  }
}
