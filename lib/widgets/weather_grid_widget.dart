import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:dev_05/utils/weather_utils.dart';

import '../material.dart';

class WeatherGridWidget extends StatelessWidget {
  final int? humidity;
  final double? windSpeed;
  final double? visibility;
  final int? pressure;
  final int? windeg;
  final int? cloudeness;
  final DateTime? sunrise;
  final DateTime? sunset;
  final double? rainvol;

  const WeatherGridWidget({
    super.key,
    this.humidity,
    this.rainvol,
    this.cloudeness,
    this.windSpeed,
    this.visibility,
    this.pressure,
    this.sunrise,
    this.sunset,
    this.windeg,
  });

  String _windDirection(int degree) {
    if (degree >= 337 || degree < 23) return 'N';
    if (degree < 67) return 'NE';
    if (degree < 113) return 'E';
    if (degree < 157) return 'SE';
    if (degree < 203) return 'S';
    if (degree < 247) return 'SW';
    if (degree < 293) return 'W';
    return 'NW';
  }

  String _windDirectionFull(int degree) {
    if (degree >= 337 || degree < 23) return 'North';
    if (degree < 67) return 'North East';
    if (degree < 113) return 'East';
    if (degree < 157) return 'South East';
    if (degree < 203) return 'South';
    if (degree < 247) return 'South West';
    if (degree < 293) return 'West';
    return 'North West';
  }

  @override
  Widget build(BuildContext context) {
    final items = _buildItems();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.88,
        ),
        itemCount: items.length,
        itemBuilder: (_, index) => _GridCard(item: items[index]),
      ),
    );
  }

  List<_GridItem> _buildItems() {
    return [
      _GridItem(
        icon: Icons.water_drop_rounded,
        iconColor: AppTheme.teal,
        label: 'Humidity',
        value: humidity != null ? '$humidity%' : '--',
      ),
      _GridItem(
        icon: Icons.navigation_rounded,
        iconColor: AppTheme.amber,
        label: 'Wind Dir.',
        value: windeg != null ? _windDirection(windeg!) : '--',
        subtitle: windeg != null ? _windDirectionFull(windeg!) : null,
        rotateIcon: windeg != null,
        rotationDeg: windeg?.toDouble() ?? 0,
      ),
      _GridItem(
        icon: Icons.air_rounded,
        iconColor: AppTheme.teal,
        label: 'Wind Speed',
        value: windSpeed != null
            ? '${windSpeed!.toStringAsFixed(1)}'
            : '--',
        unit: 'm/s',
      ),
      _GridItem(
        icon: Icons.remove_red_eye_rounded,
        iconColor: AppTheme.amber,
        label: 'Visibility',
        value: visibility != null
            ? '${visibility!.toStringAsFixed(1)}'
            : '--',
        unit: 'km',
      ),
      _GridItem(
        icon: Icons.cloud_rounded,
        iconColor: AppTheme.teal,
        label: 'Cloudiness',
        value: cloudeness != null ? '$cloudeness' : '--',
        unit: '%',
      ),
      _GridItem(
        icon: Icons.grain_rounded,
        iconColor: AppTheme.amber,
        label: 'Rain Vol.',
        value: rainvol != null
            ? rainvol!.toStringAsFixed(1)
            : '0.0',
        unit: 'mm',
      ),
      _GridItem(
        icon: Icons.speed_rounded,
        iconColor: AppTheme.teal,
        label: 'Pressure',
        value: pressure != null ? '$pressure' : '--',
        unit: 'hPa',
      ),
      _GridItem(
        icon: Icons.wb_sunny_rounded,
        iconColor: const Color(0xFFFFD060),
        label: 'Sunrise',
        value: sunrise != null ? formatTimeAMPM(sunrise!) : '--',
      ),
      _GridItem(
        icon: Icons.nightlight_round,
        iconColor: const Color(0xFF8899CC),
        label: 'Sunset',
        value: sunset != null ? formatTimeAMPM(sunset!) : '--',
      ),
    ];
  }
}

// ── Grid item data ────────────────────────────────────────────────────────────

class _GridItem {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String? unit;
  final String? subtitle;
  final bool rotateIcon;
  final double rotationDeg;

  const _GridItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    this.unit,
    this.subtitle,
    this.rotateIcon = false,
    this.rotationDeg = 0,
  });
}

// ── Grid card widget ──────────────────────────────────────────────────────────

class _GridCard extends StatelessWidget {
  final _GridItem item;
  const _GridCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: AppTheme.glassCard(radius: 18),
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 14, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon with tinted background
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item.iconColor.withOpacity(0.12),
                  ),
                  child: Center(
                    child: item.rotateIcon
                        ? Transform.rotate(
                      angle: item.rotationDeg * 3.14159 / 180,
                      child: Icon(
                        item.icon,
                        color: item.iconColor,
                        size: 18,
                      ),
                    )
                        : Icon(
                      item.icon,
                      color: item.iconColor,
                      size: 18,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Label
                Text(
                  item.label,
                  style: AppTheme.bodyFont(
                    size: 10,
                    color: AppTheme.textMuted,
                    letterSpacing: 0.3,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 5),

                // Value + unit
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: item.value,
                        style: AppTheme.displayFont(
                          size: 17,
                          weight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      if (item.unit != null)
                        TextSpan(
                          text: ' ${item.unit}',
                          style: AppTheme.bodyFont(
                            size: 10,
                            color: AppTheme.textMuted,
                          ),
                        ),
                    ],
                  ),
                ),

                // Subtitle (e.g. full wind direction name)
                if (item.subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle!,
                    style: AppTheme.bodyFont(
                      size: 9,
                      color: AppTheme.textMuted,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}