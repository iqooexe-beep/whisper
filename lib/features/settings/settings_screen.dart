import 'package:flutter/material.dart';
import '../../core/widgets/section_heading.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.themeMode, required this.onThemeChanged});
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(padding: const EdgeInsets.fromLTRB(20, 22, 20, 28), children: [
      const SectionHeading(title: 'You, on your terms', subtitle: 'A quieter kind of social space.'),
      const SizedBox(height: 20),
      Card(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
        Container(width: 52, height: 52, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF7667E8), Color(0xFF43BFA8)]), borderRadius: BorderRadius.circular(18)), child: const Icon(Icons.visibility_off_outlined, color: Colors.white, size: 26)),
        const SizedBox(width: 13),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Anonymous by intention', style: TextStyle(fontWeight: FontWeight.w800)),
          SizedBox(height: 3),
          Text('No account is required for this Phase 1 demo.', style: TextStyle(fontSize: 11)),
        ])),
      ]))),
      const SizedBox(height: 20),
      Text('APPEARANCE', style: TextStyle(fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800, color: colors.onSurfaceVariant)),
      const SizedBox(height: 8),
      Card(child: Column(children: [
        RadioListTile<ThemeMode>(value: ThemeMode.system, groupValue: themeMode, onChanged: (v) { if (v != null) onThemeChanged(v); }, title: const Text('System default'), secondary: const Icon(Icons.brightness_auto_outlined)),
        RadioListTile<ThemeMode>(value: ThemeMode.light, groupValue: themeMode, onChanged: (v) { if (v != null) onThemeChanged(v); }, title: const Text('Light mode'), secondary: const Icon(Icons.light_mode_outlined)),
        RadioListTile<ThemeMode>(value: ThemeMode.dark, groupValue: themeMode, onChanged: (v) { if (v != null) onThemeChanged(v); }, title: const Text('Dark mode'), secondary: const Icon(Icons.dark_mode_outlined)),
      ])),
      const SizedBox(height: 18),
      Text('ABOUT & SAFETY', style: TextStyle(fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800, color: colors.onSurfaceVariant)),
      const SizedBox(height: 8),
      Card(child: Column(children: [
        _InfoTile(icon: Icons.translate, title: 'Language', subtitle: 'English · More languages planned', onTap: () => _show(context, 'Multilingual support is planned for a later phase.')),
        const Divider(height: 1, indent: 56),
        _InfoTile(icon: Icons.shield_outlined, title: 'Privacy information', subtitle: 'Public anonymity is not absolute technical untraceability.', onTap: () => _show(context, 'Public anonymity means other users do not see private identity fields. Service providers may still process technical data for security, abuse prevention, and legal compliance.')),
        const Divider(height: 1, indent: 56),
        _InfoTile(icon: Icons.menu_book_outlined, title: 'Community guidelines', subtitle: 'Be thoughtful. Do not harass or expose others.', onTap: () => _show(context, 'Do not threaten, harass, dox, impersonate, exploit, or share non-consensual content. Report harmful content when reporting becomes available.')),
        const Divider(height: 1, indent: 56),
        _InfoTile(icon: Icons.health_and_safety_outlined, title: 'Safety', subtitle: 'Moderation and reporting are planned, not active yet.', onTap: () => _show(context, 'This prototype does not provide live moderation. Do not share sensitive personal information.')),
        const Divider(height: 1, indent: 56),
        _InfoTile(icon: Icons.info_outline, title: 'About WHISPER', subtitle: 'Version 1.0.0 · Phase 1 prototype', onTap: () => _show(context, 'WHISPER — Your voice matters. Your identity doesn’t. Developer: to be announced.')),
      ])),
      const SizedBox(height: 20),
      Center(child: Text('WHISPER  •  PHASE 1', style: TextStyle(fontSize: 10, letterSpacing: 1.8, color: colors.onSurfaceVariant, fontWeight: FontWeight.w800))),
    ]);
  }

  void _show(BuildContext context, String message) {
    showDialog<void>(context: context, builder: (context) => AlertDialog(content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))]));
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
    subtitle: Text(subtitle, style: const TextStyle(fontSize: 11)),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: onTap,
  );
}
