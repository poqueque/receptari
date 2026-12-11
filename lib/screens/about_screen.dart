import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:receptari/styles/app_styles.dart';

class AboutScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String version = "";

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sobre el receptari")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text("Receptari", style: AppStyles.sectionTitle),
            AppStyles.smallSeparator,
            Text("Versió $version"),
            AppStyles.mediumSeparator,
            Text("Les receptes i les fotos son de la XupXupAPI"),
          ],
        ),
      ),
    );
  }

  Future<void> init() async {
    final info = await PackageInfo.fromPlatform();
    version = info.version;
    setState(() {});
  }
}
