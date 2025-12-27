import 'package:flutter/material.dart';

class MemberSelector extends StatelessWidget {
  final String name;
  const MemberSelector({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: true,
      title: Text(name),
      onChanged: (_) {},
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}
