import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/portfolio_page.dart';
import 'package:portfolio/shared/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _light = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shubham Joshi | Portfolio',
      debugShowCheckedModeBanner: false,
      darkTheme: PortfolioAppTheme.dark,
      theme: PortfolioAppTheme.light,
      themeMode: _light ? ThemeMode.light : ThemeMode.dark,
      home: PortfolioPage(
        onThemeToggle: () => setState(() => _light = !_light),
      ),
    );
  }
}
