import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Kolom cari LGDS: pil putih 54px, tanpa garis tepi, bayangan lembut.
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
    const pill = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppTokens.radiusPill)),
      borderSide: BorderSide.none,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
        boxShadow: AppTokens.shadowSoft,
      ),
      child: TextField(
        key: fieldKey,
        controller: controller,
        autofocus: autofocus,
        onChanged: onChanged,
        style: Theme.of(context).textTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: const Icon(Icons.search, color: AppTokens.inkMuted),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spacingMd,
            vertical: 16,
          ),
          border: pill,
          enabledBorder: pill,
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(AppTokens.radiusPill),
            ),
            borderSide: BorderSide(color: AppTokens.brandDeep, width: 2),
          ),
        ),
      ),
    );
  }
}
