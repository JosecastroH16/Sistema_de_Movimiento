import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/motion_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/activity_chart.dart';
import '../widgets/connection_badge.dart';
import '../widgets/metric_card.dart';
import '../widgets/status_hero_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MotionProvider>(
      builder: (context, provider, _) {
        final status = provider.status;
        final timeFormat = DateFormat('HH:mm:ss');
        final lastDetection = status.lastDetection != null
            ? timeFormat.format(status.lastDetection!)
            : '--:--:--';

        return SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ucv Networking',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sensor ${status.deviceId}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 20),
                      StatusHeroCard(isActive: status.isActive),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          MetricCard(
                            icon: Icons.notifications_active,
                            label: 'Eventos hoy',
                            value: '${status.todayEvents}',
                          ),
                          const SizedBox(width: 12),
                          MetricCard(
                            icon: Icons.access_time,
                            label: 'Última detección',
                            value: lastDetection,
                            accentColor: AppColors.accentBlue,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _ActivityLevelBar(level: status.activityLevel),
                      const SizedBox(height: 16),
                      ActivityChart(data: provider.hourlyActivity),
                      const SizedBox(height: 16),
                      ConnectionBadge(status: status.connectionStatus),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ActivityLevelBar extends StatelessWidget {
  const _ActivityLevelBar({required this.level});

  final double level;

  @override
  Widget build(BuildContext context) {
    final percent = (level * 100).round();

    return Container(
      width: double.infinity,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nivel de actividad',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                    ),
              ),
              Text(
                '$percent%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.statusActive,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: level,
              minHeight: 10,
              backgroundColor: AppColors.accentBlue.withValues(alpha: 0.4),
              valueColor: const AlwaysStoppedAnimation(AppColors.statusActive),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Intensidad del área monitoreada',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
