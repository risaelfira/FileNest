import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final String selected;
  final Function(String) onSelect;

  const Sidebar({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      color: Colors.blueGrey,
      child: Column(
        children: [
          const SizedBox(height: 40),
          _item('dashboard'),
          _item('dokumen'),
          _item('settings'),
        ],
      ),
    );
  }

  Widget _item(String key) {
    return ListTile(
      title: Text(
        key,
        style: const TextStyle(color: Colors.white),
      ),
      selected: selected == key,
      onTap: () => onSelect(key),
    );
  }
}
