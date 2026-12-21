import 'package:material_ui/material_ui.dart';

class SearchField extends StatelessWidget {
  final String label;
  final void Function(String) onChanged;

  const SearchField({super.key, required this.label, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          prefixIcon: const Icon(Icons.search),
          label: Text(label),
        ),
      ),
    );
  }
}
