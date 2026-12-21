import 'package:material_ui/material_ui.dart';

class FoodImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const FoodImage({super.key, required this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.network(url, fit: fit, width: double.infinity);
  }
}
