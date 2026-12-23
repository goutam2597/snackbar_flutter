import 'package:material_ui/material_ui.dart';
import 'package:snackbar_flutter/snackbar_flutter.dart';

import 'device_frame.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snackbar Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF18181B),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
      ),
      themeMode: ThemeMode.light,
      home: const DeviceFrame(child: SnackBarCatalogPage()),
    );
  }
}

class _StyleEntry {
  final SnackBarStyle style;
  final String label;
  final String category;
  final String sampleMessage;
  final bool darkSurface;
  final bool singleLine;

  const _StyleEntry({
    required this.style,
    required this.label,
    required this.category,
    required this.sampleMessage,
    this.darkSurface = false,
    this.singleLine = false,
  });
}

const List<_StyleEntry> _entries = [
  // Native single-line (4)
  _StyleEntry(
    style: SnackBarStyle.iosToast,
    label: 'iOS Toast',
    category: 'Native',
    sampleMessage: 'Link copied to clipboard',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.materialSingleLine,
    label: 'Material Single Line',
    category: 'Native',
    sampleMessage: 'Message archived',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.nativeAlert,
    label: 'Native Alert',
    category: 'Native',
    sampleMessage: 'Changes saved',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.slimLine,
    label: 'Slim Line',
    category: 'Native',
    sampleMessage: 'Synced 2 minutes ago',
    singleLine: true,
  ),

  // Core (8)
  _StyleEntry(
    style: SnackBarStyle.classic,
    label: 'Classic',
    category: 'Core',
    sampleMessage: 'Invoice #1042 has been paid.',
  ),
  _StyleEntry(
    style: SnackBarStyle.minimal,
    label: 'Minimal',
    category: 'Core',
    sampleMessage: 'Draft updated automatically.',
  ),
  _StyleEntry(
    style: SnackBarStyle.ios,
    label: 'iOS Banner',
    category: 'Core',
    sampleMessage: 'Are we still on for 5 PM?',
    darkSurface: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.material,
    label: 'Material You',
    category: 'Core',
    sampleMessage: 'Update ready to install.',
  ),
  _StyleEntry(
    style: SnackBarStyle.outlined,
    label: 'Outlined',
    category: 'Core',
    sampleMessage: 'Storage is almost full.',
  ),
  _StyleEntry(
    style: SnackBarStyle.frosted,
    label: 'Frosted',
    category: 'Core',
    sampleMessage: '128 photos backed up.',
    darkSurface: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.gradient,
    label: 'Gradient',
    category: 'Core',
    sampleMessage: 'Subscription renewed.',
  ),
  _StyleEntry(
    style: SnackBarStyle.floating,
    label: 'Floating',
    category: 'Core',
    sampleMessage: 'Profile settings updated.',
  ),

  // Layouts (8)
  _StyleEntry(
    style: SnackBarStyle.compact,
    label: 'Compact',
    category: 'Layouts',
    sampleMessage: 'Copied to clipboard',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.pill,
    label: 'Pill',
    category: 'Layouts',
    sampleMessage: 'All changes saved',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.iconOnly,
    label: 'Icon Only',
    category: 'Layouts',
    sampleMessage: 'Done',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.card,
    label: 'Card',
    category: 'Layouts',
    sampleMessage: 'Weekly summary is ready to view.',
  ),
  _StyleEntry(
    style: SnackBarStyle.expanded,
    label: 'Expanded',
    category: 'Layouts',
    sampleMessage: 'Connection timed out while uploading report.pdf.',
  ),
  _StyleEntry(
    style: SnackBarStyle.banner,
    label: 'Banner',
    category: 'Layouts',
    sampleMessage: 'You are offline. Changes will sync later.',
  ),
  _StyleEntry(
    style: SnackBarStyle.bubble,
    label: 'Bubble',
    category: 'Layouts',
    sampleMessage: 'Need help configuring this package?',
  ),
  _StyleEntry(
    style: SnackBarStyle.diagonal,
    label: 'Diagonal',
    category: 'Layouts',
    sampleMessage: 'Early access expires tonight.',
  ),

  // Modern (8)
  _StyleEntry(
    style: SnackBarStyle.dynamicIsland,
    label: 'Dynamic Island',
    category: 'Modern',
    sampleMessage: 'AirPods Pro · 96%',
    singleLine: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.progressBar,
    label: 'Progress Bar',
    category: 'Modern',
    sampleMessage: 'Email sent. Tap undo to cancel.',
  ),
  _StyleEntry(
    style: SnackBarStyle.timeline,
    label: 'Timeline',
    category: 'Modern',
    sampleMessage: 'Build #204 deployed to production.',
  ),
  _StyleEntry(
    style: SnackBarStyle.ribbon,
    label: 'Ribbon',
    category: 'Modern',
    sampleMessage: 'New version available.',
  ),
  _StyleEntry(
    style: SnackBarStyle.spotlight,
    label: 'Spotlight',
    category: 'Modern',
    sampleMessage: 'Two-factor authentication enabled.',
    darkSurface: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.aurora,
    label: 'Aurora',
    category: 'Modern',
    sampleMessage: 'Workspace synced across devices.',
    darkSurface: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.brutalist,
    label: 'Brutalist',
    category: 'Modern',
    sampleMessage: 'Action cannot be undone.',
  ),
  _StyleEntry(
    style: SnackBarStyle.cyberpunk,
    label: 'Cyberpunk',
    category: 'Modern',
    sampleMessage: 'Firewall rule updated.',
    darkSurface: true,
  ),

  // Effects (8)
  _StyleEntry(
    style: SnackBarStyle.neumorphic,
    label: 'Neumorphic',
    category: 'Effects',
    sampleMessage: 'Preferences saved locally.',
  ),
  _StyleEntry(
    style: SnackBarStyle.glass,
    label: 'Glass',
    category: 'Effects',
    sampleMessage: 'Blur adapts to content behind.',
    darkSurface: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.neon,
    label: 'Neon',
    category: 'Effects',
    sampleMessage: 'Performance boost active.',
    darkSurface: true,
  ),
  _StyleEntry(
    style: SnackBarStyle.pixel,
    label: 'Pixel',
    category: 'Effects',
    sampleMessage: 'Checkpoint saved.',
  ),
  _StyleEntry(
    style: SnackBarStyle.grunge,
    label: 'Grunge',
    category: 'Effects',
    sampleMessage: 'Manual override enabled.',
  ),
  _StyleEntry(
    style: SnackBarStyle.stripe,
    label: 'Stripe',
    category: 'Effects',
    sampleMessage: 'Scheduled maintenance at 02:00 UTC.',
  ),
  _StyleEntry(
    style: SnackBarStyle.threeDimensional,
    label: '3D Block',
    category: 'Effects',
    sampleMessage: 'Streak extended to 7 days.',
  ),
  _StyleEntry(
    style: SnackBarStyle.dotted,
    label: 'Dotted',
    category: 'Effects',
    sampleMessage: 'Daily digest compiled.',
  ),
];

class SnackBarCatalogPage extends StatefulWidget {
  const SnackBarCatalogPage({super.key});

  @override
  State<SnackBarCatalogPage> createState() => _SnackBarCatalogPageState();
}

class _SnackBarCatalogPageState extends State<SnackBarCatalogPage> {
  static const _categories = [
    'All',
    'Native',
    'Core',
    'Layouts',
    'Modern',
    'Effects',
  ];

  int _tab = 0;
  String _category = 'All';
  SnackBarType _type = SnackBarType.success;
  SnackBarPosition _position = SnackBarPosition.bottom;
  SnackBarDismissDirection _dismissDirection = SnackBarDismissDirection.any;
  bool _dark = false;
  bool _showAction = true;
  bool _showCountdown = true;
  bool _showClose = false;
  bool _showProgress = false;
  bool _replaceExisting = true;

  List<_StyleEntry> get _visible => _category == 'All'
      ? _entries
      : _entries.where((e) => e.category == _category).toList();

  void _show(_StyleEntry entry) {
    CustomSnackBar.show(
      context: context,
      title: entry.label,
      message: entry.sampleMessage,
      type: _type,
      style: entry.style,
      position: _position,
      duration: Duration(seconds: _showCountdown ? 5 : 3),
      replaceExisting: _replaceExisting,
      dismissDirection: _dismissDirection,
      dismissOnAction: true,
      showCloseButton: _showClose,
      showProgressBar: _showProgress,
      showCountdown: _showCountdown,
      timestamp: 'now',
      actionLabel: _showAction ? 'Undo' : null,
      onActionPressed: _showAction ? () {} : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = _dark ? const Color(0xFF0A0A0B) : const Color(0xFFFAFAFA);
    final surface = _dark ? const Color(0xFF141416) : Colors.white;
    final border = _dark ? const Color(0xFF27272A) : const Color(0xFFE4E4E7);
    final textPrimary = _dark
        ? const Color(0xFFFAFAFA)
        : const Color(0xFF09090B);
    final textMuted = _dark ? const Color(0xFFA1A1AA) : const Color(0xFF71717A);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 58,
        titleSpacing: 16,
        title: Row(
          children: [
            Text(
              'Snackbar Flutter',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '2.1.0',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: textMuted,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle appearance',
            onPressed: () => setState(() => _dark = !_dark),
            icon: Icon(
              _dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: textPrimary,
              size: 20,
            ),
          ),
          IconButton(
            tooltip: 'Clear active snackbars',
            onPressed: CustomSnackBar.dismissAll,
            icon: Icon(Icons.clear_all_rounded, color: textPrimary, size: 20),
          ),
          const SizedBox(width: 4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: border),
        ),
      ),
      body: _tab == 0
          ? _buildCatalog(surface, border, textPrimary, textMuted)
          : _buildSettings(surface, border, textPrimary, textMuted),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: surface,
          border: Border(top: BorderSide(color: border, width: 1)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 58,
            child: Row(
              children: [
                _buildNavItem(
                  index: 0,
                  icon: Icons.view_agenda_outlined,
                  activeIcon: Icons.view_agenda_rounded,
                  label: 'Styles (${_entries.length})',
                  textPrimary: textPrimary,
                  textMuted: textMuted,
                ),
                _buildNavItem(
                  index: 1,
                  icon: Icons.tune_rounded,
                  activeIcon: Icons.tune_rounded,
                  label: 'Options',
                  textPrimary: textPrimary,
                  textMuted: textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required Color textPrimary,
    required Color textMuted,
  }) {
    final selected = _tab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _tab = index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selected ? activeIcon : icon,
              size: 20,
              color: selected ? textPrimary : textMuted,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? textPrimary : textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCatalog(
    Color surface,
    Color border,
    Color textPrimary,
    Color textMuted,
  ) {
    final items = _visible;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            color: surface,
            padding: const EdgeInsets.only(top: 10, bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category filter row
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 6),
                    itemBuilder: (context, i) {
                      final cat = _categories[i];
                      final active = _category == cat;
                      return GestureDetector(
                        onTap: () => setState(() => _category = cat),
                        child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 13),
                          decoration: BoxDecoration(
                            color: active ? textPrimary : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: active ? textPrimary : border,
                            ),
                          ),
                          child: Text(
                            cat,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: active
                                  ? (_dark
                                        ? const Color(0xFF09090B)
                                        : Colors.white)
                                  : textMuted,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                // Type color-dot selector row
                SizedBox(
                  height: 30,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: SnackBarType.values.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 6),
                    itemBuilder: (context, i) {
                      final t = SnackBarType.values[i];
                      final active = _type == t;
                      final dot = _typeColor(t);
                      return GestureDetector(
                        onTap: () => setState(() => _type = t),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: active
                                ? (_dark
                                      ? const Color(0xFF27272A)
                                      : const Color(0xFFF4F4F5))
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: active ? textMuted : border,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: dot,
                                  shape: BoxShape.circle,
                                  border: t == SnackBarType.light
                                      ? Border.all(
                                          color: const Color(0xFFA1A1AA),
                                        )
                                      : null,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                t.name[0].toUpperCase() + t.name.substring(1),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: active
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: active ? textPrimary : textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: Container(height: 1, color: border)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 92),
          sliver: SliverList.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final entry = items[index];
              final cardDark = _dark || entry.darkSurface;
              return Material(
                color: cardDark ? const Color(0xFF141416) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: cardDark ? const Color(0xFF27272A) : border,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _show(entry),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              entry.label,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: cardDark
                                    ? const Color(0xFFFAFAFA)
                                    : const Color(0xFF09090B),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              entry.category,
                              style: TextStyle(
                                fontSize: 11,
                                color: cardDark
                                    ? const Color(0xFF71717A)
                                    : const Color(0xFFA1A1AA),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              entry.style.name,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontFamily: 'monospace',
                                color: cardDark
                                    ? const Color(0xFFA1A1AA)
                                    : const Color(0xFF71717A),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        IgnorePointer(
                          child: SnackBarView(
                            title: entry.label,
                            message: entry.sampleMessage,
                            type: _type,
                            style: entry.style,
                            actionLabel:
                                _showAction &&
                                    entry.style != SnackBarStyle.iconOnly &&
                                    entry.style != SnackBarStyle.compact &&
                                    entry.style != SnackBarStyle.pill &&
                                    entry.style != SnackBarStyle.dynamicIsland
                                ? 'Undo'
                                : null,
                            showCloseButton: _showClose,
                            showProgressBar: _showProgress,
                            showCountdown: _showCountdown,
                            progress: 0.72,
                            remainingSeconds: 4,
                            timestamp: 'now',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSettings(
    Color surface,
    Color border,
    Color textPrimary,
    Color textMuted,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionLabel('POSITION', textMuted),
        Container(
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: SnackBarPosition.values.map((pos) {
              final active = _position == pos;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GestureDetector(
                    onTap: () => setState(() => _position = pos),
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: active ? textPrimary : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: active ? textPrimary : border,
                        ),
                      ),
                      child: Text(
                        pos == SnackBarPosition.top ? 'Top' : 'Bottom',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: active
                              ? (_dark ? const Color(0xFF09090B) : Colors.white)
                              : textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 18),
        _sectionLabel('DISMISS DIRECTION', textMuted),
        Container(
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border),
          ),
          padding: const EdgeInsets.all(12),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: SnackBarDismissDirection.values.map((dir) {
              final active = _dismissDirection == dir;
              return GestureDetector(
                onTap: () => setState(() => _dismissDirection = dir),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: active ? textPrimary : Colors.transparent,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(color: active ? textPrimary : border),
                  ),
                  child: Text(
                    dir.name[0].toUpperCase() + dir.name.substring(1),
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: active
                          ? (_dark ? const Color(0xFF09090B) : Colors.white)
                          : textPrimary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 18),
        _sectionLabel('BEHAVIOR', textMuted),
        Container(
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border),
          ),
          child: Column(
            children: [
              _switchRow(
                'Replace existing snackbar',
                'Dismiss previous before showing next',
                _replaceExisting,
                (v) => setState(() => _replaceExisting = v),
                textPrimary,
                textMuted,
              ),
              Divider(height: 1, color: border),
              _switchRow(
                'Show action button',
                'Include Undo action where supported',
                _showAction,
                (v) => setState(() => _showAction = v),
                textPrimary,
                textMuted,
              ),
              Divider(height: 1, color: border),
              _switchRow(
                'Show undo timer',
                'Circular countdown ring inside action button',
                _showCountdown,
                (v) => setState(() => _showCountdown = v),
                textPrimary,
                textMuted,
              ),
              Divider(height: 1, color: border),
              _switchRow(
                'Show close button',
                'Display trailing dismiss icon',
                _showClose,
                (v) => setState(() => _showClose = v),
                textPrimary,
                textMuted,
              ),
              Divider(height: 1, color: border),
              _switchRow(
                'Show progress bar',
                'Countdown bar synced with duration',
                _showProgress,
                (v) => setState(() => _showProgress = v),
                textPrimary,
                textMuted,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          color: color,
        ),
      ),
    );
  }

  Widget _switchRow(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
    Color textPrimary,
    Color textMuted,
  ) {
    return SwitchListTile.adaptive(
      dense: true,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: textMuted),
      ),
      value: value,
      onChanged: onChanged,
    );
  }

  Color _typeColor(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return const Color(0xFF10B981);
      case SnackBarType.error:
        return const Color(0xFFEF4444);
      case SnackBarType.warning:
        return const Color(0xFFF59E0B);
      case SnackBarType.info:
        return const Color(0xFF3B82F6);
      case SnackBarType.primary:
        return const Color(0xFF8B5CF6);
      case SnackBarType.secondary:
        return const Color(0xFF6B7280);
      case SnackBarType.dark:
        return const Color(0xFF1F2937);
      case SnackBarType.light:
        return const Color(0xFFF3F4F6);
      case SnackBarType.gradient:
        return const Color(0xFFEC4899);
      case SnackBarType.custom:
        return const Color(0xFF06B6D4);
    }
  }
}
