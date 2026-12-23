import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

/// Responsive iPhone frame used for the interactive web demo.
class DeviceFrame extends StatelessWidget {
  final Widget child;

  const DeviceFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      return child;
    }

    return ColoredBox(
      color: const Color(0xFF0B1020),
      child: Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: Container(
            width: 430,
            height: 932,
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(55),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 40,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(47),
                child: Navigator(
                  onGenerateRoute: (_) =>
                      MaterialPageRoute(builder: (_) => child),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
