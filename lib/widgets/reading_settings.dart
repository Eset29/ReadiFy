import 'package:flutter/material.dart';

class ReadingSettings extends StatefulWidget {
  final double fontSize;
  final bool isDarkMode;
  final ValueChanged<double> onFontSizeChanged;
  final ValueChanged<bool> onDarkModeChanged;

  const ReadingSettings({
    required this.fontSize,
    required this.isDarkMode,
    required this.onFontSizeChanged,
    required this.onDarkModeChanged,
    Key? key,
  }) : super(key: key);

  @override
  _ReadingSettingsState createState() => _ReadingSettingsState();
}

class _ReadingSettingsState extends State<ReadingSettings> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Yazı Boyutu: ${widget.fontSize.toInt()}'),
        Slider(
          value: widget.fontSize,
          min: 12,
          max: 24,
          onChanged: widget.onFontSizeChanged,
        ),
        SwitchListTile(
          title: Text('Gece Modu'),
          value: widget.isDarkMode,
          onChanged: widget.onDarkModeChanged,
        ),
      ],
    );
  }
}
