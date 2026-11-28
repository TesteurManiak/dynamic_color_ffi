import 'package:dynamic_color_ffi/dynamic_color_ffi.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _isDarkNotifier = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isDarkNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (schemes) {
        final lightDynamic = schemes?.light;
        final darkDynamic = schemes?.dark;

        return ValueListenableBuilder(
          valueListenable: _isDarkNotifier,
          builder: (context, isDark, child) {
            final mode = isDark ? ThemeMode.dark : ThemeMode.light;
            return MaterialApp(
              theme: ThemeData(colorScheme: lightDynamic),
              darkTheme: ThemeData(colorScheme: darkDynamic),
              themeMode: mode,
              home: _HomePage(
                hasLight: lightDynamic != null,
                hasDark: darkDynamic != null,
                onToggleTheme: () =>
                    _isDarkNotifier.value = !_isDarkNotifier.value,
              ),
            );
          },
        );
      },
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage({
    required this.hasLight,
    required this.hasDark,
    required this.onToggleTheme,
  });

  final bool hasLight;
  final bool hasDark;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final cs = ColorScheme.of(context);
    final hasColor =
        (brightness == .light && hasLight) || (brightness == .dark && hasDark);

    return Scaffold(
      appBar: AppBar(title: const Text('Plugin example app')),
      floatingActionButton: FloatingActionButton(
        onPressed: onToggleTheme,
        child: const Icon(Icons.brightness_6),
      ),
      body: Center(
        child: ColoredSquare(
          color: hasColor ? cs.primary : null,
          onColor: hasColor ? cs.onPrimary : null,
          description: hasColor
              ? 'Primary color'
              : 'No dynamic color available',
        ),
      ),
    );
  }
}

class ColoredSquare extends StatelessWidget {
  const ColoredSquare({
    required this.color,
    required this.onColor,
    required this.description,
    super.key,
  });

  final Color? color;
  final Color? onColor;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color, borderRadius: .circular(8)),
      child: Text(
        description,
        style: TextStyle(color: onColor),
        textAlign: .center,
      ),
    );
  }
}
