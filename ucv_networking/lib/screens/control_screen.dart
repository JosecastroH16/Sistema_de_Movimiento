import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/motion_provider.dart';
import '../theme/app_theme.dart';

class ControlScreen extends StatelessWidget {
  const ControlScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MotionProvider>(
      builder: (context, provider, _) {
        final config = provider.config;
        final isActive = provider.status.isActive;

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(
                'Control',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Panel de configuración del sistema',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              _ControlCard(
                title: 'Activar sistema',
                subtitle: isActive
                    ? 'El monitoreo está en ejecución'
                    : 'El sistema está detenido',
                icon: Icons.power_settings_new,
                trailing: Transform.scale(
                  scale: 1.1,
                  child: Switch(
                    value: isActive,
                    onChanged: provider.toggleSystem,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _ControlCard(
                title: 'Sensibilidad del sensor',
                subtitle: _sensitivityLabel(config.sensitivity),
                icon: Icons.tune,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Slider(
                      value: config.sensitivity.toDouble(),
                      min: 1,
                      max: 10,
                      divisions: 9,
                      label: '${config.sensitivity}',
                      onChanged: (v) => provider.updateSensitivity(v.round()),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Baja', style: Theme.of(context).textTheme.bodySmall),
                        Text('Alta', style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _ControlCard(
                title: 'Horario de monitoreo',
                subtitle: '${config.scheduleStart} — ${config.scheduleEnd}',
                icon: Icons.schedule,
                child: Column(
                  children: [
                    _TimeRow(
                      label: 'Inicio',
                      value: config.scheduleStart,
                      onTap: () => _pickTime(
                        context,
                        config.scheduleStart,
                        (time) => provider.updateSchedule(start: time),
                      ),
                    ),
                    const Divider(color: AppColors.accentBlue, height: 24),
                    _TimeRow(
                      label: 'Fin',
                      value: config.scheduleEnd,
                      onTap: () => _pickTime(
                        context,
                        config.scheduleEnd,
                        (time) => provider.updateSchedule(end: time),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _ControlCard(
                title: 'Notificaciones',
                subtitle: 'Alertas al detectar movimiento',
                icon: Icons.notifications_outlined,
                trailing: Switch(
                  value: config.notificationsEnabled,
                  onChanged: provider.toggleNotifications,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    provider.saveConfig();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Configuración guardada correctamente'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.statusActive,
                    foregroundColor: AppColors.primaryDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: const Text(
                    'Aplicar configuración',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _sensitivityLabel(int value) {
    if (value <= 3) return 'Sensibilidad baja (nivel $value)';
    if (value <= 7) return 'Sensibilidad media (nivel $value)';
    return 'Sensibilidad alta (nivel $value)';
  }

  Future<void> _pickTime(
    BuildContext context,
    String current,
    void Function(String) onSelected,
  ) async {
    final parts = current.split(':');
    final initial = TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );

    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.statusActive,
              surface: AppColors.primaryBlue,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formatted =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      onSelected(formatted);
    }
  }
}

class _ControlCard extends StatelessWidget {
  const _ControlCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.trailing,
    this.child,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.statusActive.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.statusActive, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          if (child != null) ...[
            const SizedBox(height: 16),
            child!,
          ],
        ],
      ),
    );
  }
}

class _TimeRow extends StatelessWidget {
  const _TimeRow({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        TextButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.edit, size: 18),
          label: Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.statusActive,
                ),
          ),
        ),
      ],
    );
  }
}
