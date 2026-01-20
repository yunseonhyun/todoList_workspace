import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../widgets/theme/theme_list.dart';
/*
lib
├──────widgets/
│         ├──────theme_card.dart   # 테마 카드 메인
│         ├──────theme_purchase_dialog.dart # 구매 다이얼로그
│         └──────theme_list.dart # 테마 목록
└─────screens/
          └──────theme_setting_screen.dart # 테마 설정 화면
 */
class ThemeSettingScreen extends StatelessWidget {
  const ThemeSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(onPressed: (){
            context.go('/');
          }, icon: Icon(Icons.arrow_back)),
        title: const Text("테마 설정"),
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return ThemeList(themeProvider: themeProvider);
        }
      )
    );
  }
}