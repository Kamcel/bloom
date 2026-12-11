import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/widgets.dart';

class Label extends StatelessWidget {
  const Label(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: context.text.labelLarge);
}
