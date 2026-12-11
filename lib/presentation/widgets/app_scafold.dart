import 'package:crypto/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNav,
    this.glow = true, // kept for compatibility, no longer used
    this.dark = false,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNav;
  final bool glow;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: dark ? AppStyle.darkDecoration : AppStyle.plainBg,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: false,
        appBar: appBar,
        body: DefaultTextStyle(
          style: AppStyle.text(14, color: dark ? Colors.white : AppStyle.ink),
          child: body,
        ),
        bottomNavigationBar: bottomNav == null
            ? null
            : SafeArea(top: false, child: bottomNav!),
        resizeToAvoidBottomInset: true,
      ),
    );
  }
}