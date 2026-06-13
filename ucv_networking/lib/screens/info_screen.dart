import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/system_status.dart';
import '../providers/motion_provider.dart';
import '../theme/app_theme.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MotionProvider>(
      builder: (context, provider, _) {
        final status = provider.status;

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(
                'Información',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Estado del dispositivo y estadísticas',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              _InfoCard(
                title: 'Dispositivo',
                icon: Icons.router,
                children: [
                  _InfoRow(label: 'ID', value: status.deviceId),
                  _InfoRow(label: 'Modelo', value: 'PIR Sensor v2.1'),
                  _InfoRow(
                    label: 'Estado',
                    value: _connectionLabel(status.connectionStatus),
                    valueColor: status.connectionStatus == ConnectionStatus.online
                        ? AppColors.statusActive
                        : AppColors.statusAlert,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _InfoCard(
                title: 'Estadísticas generales',
                icon: Icons.analytics_outlined,
                children: [
                  _InfoRow(
                    label: 'Total eventos (mes)',
                    value: '${provider.totalEventsThisMonth}',
                  ),
                  _InfoRow(
                    label: 'Promedio diario',
                    value: provider.dailyAverage.toStringAsFixed(1),
                  ),
                  _InfoRow(
                    label: 'Día más activo',
                    value: provider.mostActiveDay,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _InfoCard(
                title: 'Sistema',
                icon: Icons.info_outline,
                children: const [
                  _InfoRow(label: 'Aplicación', value: 'Ucv Networking v1.0.0'),
                  _InfoRow(label: 'Firmware', value: 'v2.1.3'),
                  _InfoRow(label: 'Última sincronización', value: 'Hace 2 min'),
                ],
              ),
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.shield,
                      size: 48,
                      color: AppColors.statusActive.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ucv Networking',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.statusActive,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sistema inteligente de detección de movimiento',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _connectionLabel(ConnectionStatus status) {
    return switch (status) {
      ConnectionStatus.online => 'En línea',
      ConnectionStatus.offline => 'Desconectado',
      ConnectionStatus.connecting => 'Conectando',
    };
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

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
              Icon(icon, color: AppColors.statusActive, size: 22),
              const SizedBox(width: 10),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: valueColor ?? AppColors.surfaceWhite,
                ),
          ),
        ],
      ),
    );
  }
}
