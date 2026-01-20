import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/providers/theme_provider.dart';
import 'package:todo_app/widgets/theme/theme_card.dart';
import 'package:todo_app/widgets/theme/theme_purchase_dialog.dart';

class ThemeList extends StatelessWidget{
  final ThemeProvider themeProvider;

  const ThemeList({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    final themes = [
      (AppThemeType.purple, Color(0xFF6200EE)),
      (AppThemeType.pink, Color(0xFFE91E63)),
      (AppThemeType.blue, Color(0xFF2196F3)),
      (AppThemeType.green, Color(0xFF00C11C)),
      (AppThemeType.gold, Color(0xFFDCA61F)),
    ];

    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text('테마선택'),
        ...themes.map((data) => Padding(padding: EdgeInsets.only(bottom: 12),
        child: ThemeCard(
            themeProvider: themeProvider,
            theme: data.$1,
            color: data.$2,
            onPurchaseRequested: () => showDialog(context: context,
                builder: (_) => ThemePurchaseDialog(themeProvider: themeProvider, theme: data.$1))),
        ))
      ],
    );
  }


}