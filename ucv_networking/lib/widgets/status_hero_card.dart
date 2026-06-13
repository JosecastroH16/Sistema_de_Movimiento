import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatusHeroCard extends StatefulWidget {
  const StatusHeroCard({
    super.key,
    required this.isActive,
  });

  final bool isActive;

  @override
  State<StatusHeroCard> createState() => _StatusHeroCardState();
}

class _StatusHeroCardState extends State<StatusHeroCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.35, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeColor =
        widget.isActive ? AppColors.statusActive : AppColors.statusInactive;
    final statusText =
        widget.isActive ? 'SISTEMA ACTIVO' : 'SISTEMA INACTIVO';

    if (widget.isActive) {
      _pulseController.repeat(reverse: true);
    } else {
      _pulseController.stop();
      _pulseController.value = 0.5;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryBlue, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: activeColor.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: activeColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: activeColor.withValues(
                    alpha: widget.isActive ? _pulseAnimation.value * 0.25 : 0.1,
                  ),
                  border: Border.all(
                    color: activeColor.withValues(
                      alpha: widget.isActive ? _pulseAnimation.value : 0.5,
                    ),
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.sensors,
                  size: 48,
                  color: activeColor,
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isActive)
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, _) {
                    return Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: activeColor.withValues(alpha: _pulseAnimation.value),
                        boxShadow: [
                          BoxShadow(
                            color: activeColor.withValues(alpha: 0.6),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              Text(
                statusText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: activeColor,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            widget.isActive
                ? 'Monitoreo en tiempo real activo'
                : 'El sensor está en pausa',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
