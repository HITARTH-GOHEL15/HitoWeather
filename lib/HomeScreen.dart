import 'dart:ui';
import 'package:dev_05/SearchCity.dart';
import 'package:dev_05/Services/weather_service.dart';
import 'package:dev_05/utils/permission_utils.dart';
import 'package:dev_05/utils/weather_utils.dart';
import 'package:dev_05/widgets/weather_grid_widget.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart';
import 'material.dart';
import 'model/weather_model.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  WeatherModel? currentWeather;
  double? todayMinTemp;
  double? todayMaxTemp;
  List<HourlyWeather> hourlyForecast = [];
  List<DailyWeather> fiveDayForecast = [];
  String? selectedCity;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchWeatherdata();
  }

  bool isDayTime() {
    if (currentWeather == null) return true;
    final cityNow = currentWeather!.localTime;
    return cityNow.isAfter(currentWeather!.sunrise) &&
        cityNow.isBefore(currentWeather!.sunset);
  }

  String getDayLabel(DateTime date) {
    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));
    if (date.day == today.day &&
        date.month == today.month &&
        date.year == today.year) {
      return 'Today';
    } else if (date.day == tomorrow.day &&
        date.month == tomorrow.month &&
        date.year == tomorrow.year) {
      return 'Tomorrow';
    } else {
      return ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
      [date.weekday % 7];
    }
  }

  Future<void> refreshWeather() async {
    if (selectedCity != null) {
      await fetchWeatherByCity(selectedCity!);
    } else {
      await fetchWeatherdata();
    }
  }

  Future<void> fetchWeatherByCity(String city) async {
    setState(() => isLoading = true);
    try {
      final currentData =
      await WeatherServices.getCurrentWeatherByCity(city);
      currentWeather = WeatherModel.fromJson(currentData);
      final int timezoneOffset = currentData['timezone'] ?? 0;
      final int currentDt = currentData['dt'] ?? 0;

      final DateTime cityNow = DateTime.fromMillisecondsSinceEpoch(
        (currentDt + timezoneOffset) * 1000,
        isUtc: true,
      );

      final forecastData = await WeatherServices.getForecastByCity(city);
      final List list = forecastData['list'];

      hourlyForecast = list
          .where((item) {
        final itemTime =
        DateTime.parse(item['dt_txt']).toUtc();
        return itemTime.isAfter(cityNow);
      })
          .take(6)
          .map((item) => HourlyWeather.fromJson(item))
          .toList();

      Map<String, List<Map<String, dynamic>>> dailyData = {};
      for (var item in list) {
        final utcTime = DateTime.parse(item['dt_txt']).toUtc();
        final localTime =
        utcTime.add(Duration(seconds: timezoneOffset));
        final date = localTime.toIso8601String().substring(0, 10);
        dailyData.putIfAbsent(date, () => []);
        dailyData[date]!.add(item);
      }

      final todayDate =
      cityNow.toIso8601String().substring(0, 10);
      if (dailyData.containsKey(todayDate)) {
        final todayItems = dailyData[todayDate]!;
        todayMinTemp = todayItems
            .map((e) => e['main']['temp_min'] as num)
            .reduce((a, b) => a < b ? a : b)
            .toDouble();
        todayMaxTemp = todayItems
            .map((e) => e['main']['temp_max'] as num)
            .reduce((a, b) => a > b ? a : b)
            .toDouble();
      }

      fiveDayForecast = dailyData.entries.take(5).map((entry) {
        final items = entry.value;
        final midday = items.length > 4 ? items[4] : items.first;
        final min = items
            .map((e) => e['main']['temp_min'] as num)
            .reduce((a, b) => a < b ? a : b)
            .toDouble();
        final max = items
            .map((e) => e['main']['temp_max'] as num)
            .reduce((a, b) => a > b ? a : b)
            .toDouble();
        return DailyWeather(
          date: DateTime.parse(entry.key),
          minTemp: min,
          maxTemp: max,
          main: midday['weather'][0]['main'],
          icon: midday['weather'][0]['icon'],
        );
      }).toList();
    } catch (e) {
      debugPrint('Error fetching weather by city: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> fetchWeatherdata() async {
    bool hasPermission = await handleLocationPermission(context);
    if (!hasPermission) return;

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final currentData = await WeatherServices.getCurrentWeather(
      position.latitude,
      position.longitude,
    );
    final forecastData = await WeatherServices.getForecast(
      position.latitude,
      position.longitude,
    );
    final List list = forecastData['list'];

    setState(() {
      currentWeather = WeatherModel.fromJson(currentData);
      final now = DateTime.now();
      hourlyForecast = list
          .where((item) =>
          DateTime.parse(item['dt_txt']).isAfter(now))
          .take(6)
          .map((item) => HourlyWeather.fromJson(item))
          .toList();

      Map<String, List<Map<String, dynamic>>> dailyData = {};
      for (var item in list) {
        String date = item['dt_txt'].substring(0, 10);
        dailyData.putIfAbsent(date, () => []);
        dailyData[date]!.add(item);
      }

      final todayDate =
      DateTime.now().toIso8601String().substring(0, 10);
      if (dailyData.containsKey(todayDate)) {
        final todayItems = dailyData[todayDate]!;
        todayMinTemp = todayItems
            .map((e) => e['main']['temp_min'] as num)
            .reduce((a, b) => a < b ? a : b)
            .toDouble();
        todayMaxTemp = todayItems
            .map((e) => e['main']['temp_max'] as num)
            .reduce((a, b) => a > b ? a : b)
            .toDouble();
      }

      fiveDayForecast = dailyData.entries.take(5).map((entry) {
        final items = entry.value;
        final midday = items.length > 4 ? items[4] : items.first;
        final min = items
            .map((e) => e['main']['temp_min'] as num)
            .reduce((a, b) => a < b ? a : b)
            .toDouble();
        final max = items
            .map((e) => e['main']['temp_max'] as num)
            .reduce((a, b) => a > b ? a : b)
            .toDouble();
        return DailyWeather(
          date: DateTime.parse(entry.key),
          minTemp: min,
          maxTemp: max,
          main: midday['weather'][0]['main'],
          icon: midday['weather'][0]['icon'],
        );
      }).toList();

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDay = isDayTime();

    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: isLoading
          ? _buildLoadingScreen()
          : _buildWeatherContent(isDay),
    );
  }

  // ── Loading screen ────────────────────────────────────────────
  Widget _buildLoadingScreen() {
    return Container(
      color: AppTheme.bgDeep,
      child: Stack(
        children: [
          Positioned(
            top: -80,
            right: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  AppTheme.teal.withOpacity(0.08),
                  Colors.transparent,
                ]),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Lottie.asset(
                  'assets/animations/loading.json',
                  width: 140,
                  height: 140,
                ),
                const SizedBox(height: 20),
                Text(
                  'FETCHING WEATHER',
                  style: AppTheme.bodyFont(
                    size: 11,
                    color: AppTheme.textMuted,
                    letterSpacing: 2.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Main weather content ─────────────────────────────────────
  Widget _buildWeatherContent(bool isDay) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      // Subtle gradient background — much darker than original
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDay
              ? [
            const Color(0xFF0A1628),
            const Color(0xFF080F1E),
            const Color(0xFF040C16),
          ]
              : [
            const Color(0xFF060912),
            const Color(0xFF04080F),
            const Color(0xFF020509),
          ],
        ),
      ),
      child: RefreshIndicator(
        color: AppTheme.teal,
        backgroundColor: AppTheme.bgCard,
        displacement: 60,
        onRefresh: refreshWeather,
        child: Stack(
          children: [
            // Ambient glows
            Positioned(
              top: -60,
              right: -60,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppTheme.teal.withOpacity(0.07),
                    Colors.transparent,
                  ]),
                ),
              ),
            ),
            Positioned(
              bottom: 100,
              left: -80,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppTheme.amber.withOpacity(0.05),
                    Colors.transparent,
                  ]),
                ),
              ),
            ),

            // Lottie weather animation (subtle, behind content)
            if (currentWeather != null)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: 0.45,
                  child: Lottie.asset(
                    getWeatherLottie(currentWeather!.main, isDay),
                    height: 280,
                    fit: BoxFit.cover,
                    repeat: true,
                  ),
                ),
              ),

            // Scrollable content
            SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 54),

                  // ── Top bar ──────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentWeather?.cityName ?? '--',
                              style: AppTheme.displayFont(
                                size: 26,
                                weight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            if (currentWeather != null)
                              Text(
                                formatTimeAMPM(
                                    currentWeather!.localTime),
                                style: AppTheme.bodyFont(
                                  size: 13,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                          ],
                        ),
                        Row(
                          children: [
                            _IconBtn(
                              icon: Icons.add_location_alt_outlined,
                              onTap: () async {
                                final city =
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const Searchcity(),
                                  ),
                                );
                                if (city != null) {
                                  selectedCity = city;
                                  fetchWeatherByCity(city);
                                }
                              },
                            ),
                            const SizedBox(width: 8),
                            _IconBtn(
                              icon: Icons.tune_rounded,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 36),

                  // ── Temperature display ───────────────────────
                  if (currentWeather != null)
                    TweenAnimationBuilder<double>(
                      tween: Tween(
                          begin: 0, end: currentWeather!.temp),
                      duration:
                      const Duration(milliseconds: 1400),
                      curve: Curves.easeOut,
                      builder: (context, value, _) {
                        return Text(
                          '${value.round()}°',
                          style: AppTheme.displayFont(
                            size: 130,
                            weight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        );
                      },
                    )
                  else
                    Text(
                      '--°',
                      style: AppTheme.displayFont(
                        size: 130,
                        weight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),

                  // ── Condition label ───────────────────────────
                  Text(
                    currentWeather != null
                        ? formatWeatherText(currentWeather!.main)
                        .toUpperCase()
                        : '--',
                    style: AppTheme.displayFont(
                      size: 14,
                      weight: FontWeight.w600,
                      color: AppTheme.teal,
                      letterSpacing: 2.5,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // ── Min/max + feels like ──────────────────────
                  Text(
                    currentWeather != null &&
                        todayMinTemp != null &&
                        todayMaxTemp != null
                        ? '↓ ${todayMinTemp!.round()}°  ·  ↑ ${todayMaxTemp!.round()}°'
                        : '↓ --°  ·  ↑ --°',
                    style: AppTheme.bodyFont(
                      size: 15,
                      color: AppTheme.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    currentWeather != null
                        ? 'Feels like ${currentWeather!.feelsLike.round()}°'
                        : '--',
                    style: AppTheme.bodyFont(
                      size: 13,
                      color: AppTheme.textMuted,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ── Weather description card ──────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    child: _GlassCard(
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.teal.withOpacity(0.12),
                              border: Border.all(
                                color: AppTheme.teal.withOpacity(0.2),
                              ),
                            ),
                            child: const Icon(
                              Icons.info_outline_rounded,
                              color: AppTheme.teal,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Weather Description',
                                  style: AppTheme.bodyFont(
                                    size: 12,
                                    color: AppTheme.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  currentWeather != null
                                      ? formatDescription(
                                      currentWeather!
                                          .description)
                                      : '--',
                                  style: AppTheme.displayFont(
                                    size: 17,
                                    weight: FontWeight.w600,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ── Hourly forecast ───────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    child: _GlassCard(
                      padding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 6),
                      child: SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: hourlyForecast.length,
                          itemBuilder: (context, index) {
                            final hour = hourlyForecast[index];
                            final isNow = index == 0;
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 8),
                              child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Text(
                                    isNow
                                        ? 'Now'
                                        : hour.formattedTime,
                                    style: AppTheme.bodyFont(
                                      size: 12,
                                      color: isNow
                                          ? AppTheme.teal
                                          : AppTheme.textMuted,
                                      weight: isNow
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  getWeatherIcon(hour.icon),
                                  const SizedBox(height: 7),
                                  Text(
                                    '${hour.temp.round()}°',
                                    style: AppTheme.displayFont(
                                      size: 17,
                                      weight: isNow
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      color: isNow
                                          ? AppTheme.textPrimary
                                          : AppTheme.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  // ── 5-day forecast ────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    child: _GlassCard(
                      child: Column(
                        children: List.generate(
                            fiveDayForecast.length, (index) {
                          final day = fiveDayForecast[index];
                          final label = getDayLabel(day.date);
                          final isToday = label == 'Today';
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10),
                            child: Row(
                              children: [
                                // Date
                                SizedBox(
                                  width: 40,
                                  child: Text(
                                    '${day.date.day}/${day.date.month}',
                                    style: AppTheme.bodyFont(
                                      size: 12,
                                      color: AppTheme.textMuted,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                // Day label
                                Expanded(
                                  child: Text(
                                    label,
                                    style: AppTheme.displayFont(
                                      size: 16,
                                      weight: isToday
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      color: isToday
                                          ? AppTheme.teal
                                          : AppTheme.textPrimary,
                                    ),
                                  ),
                                ),
                                // Icon
                                getWeatherIcon(day.icon),
                                const SizedBox(width: 20),
                                // Temps
                                Text(
                                  '${day.minTemp.round()}°',
                                  style: AppTheme.displayFont(
                                    size: 16,
                                    color: AppTheme.textMuted,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '/',
                                  style: AppTheme.bodyFont(
                                      color: AppTheme.textMuted),
                                ),
                                const SizedBox(width: 6),
                                SizedBox(
                                  width: 36,
                                  child: Text(
                                    '${day.maxTemp.round()}°',
                                    style: AppTheme.displayFont(
                                      size: 16,
                                      weight: FontWeight.w600,
                                      color: AppTheme.textPrimary,
                                    ),
                                    textAlign: TextAlign.right,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ),

                  // ── Weather grid ──────────────────────────────
                  WeatherGridWidget(
                    cloudeness: currentWeather?.cloudiness,
                    rainvol: currentWeather?.rainVolume,
                    humidity: currentWeather?.humidity,
                    windSpeed: currentWeather?.windSpeed,
                    visibility: currentWeather?.visibility,
                    pressure: currentWeather?.pressure,
                    sunrise: currentWeather?.sunrise,
                    sunset: currentWeather?.sunset,
                    windeg: currentWeather?.windDeg,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared glass card widget ─────────────────────────────────────────────────

class _GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const _GlassCard({required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: padding ??
              const EdgeInsets.symmetric(
                  vertical: 16, horizontal: 18),
          decoration: AppTheme.glassCard(radius: 20),
          child: child,
        ),
      ),
    );
  }
}

// ── Icon button widget ───────────────────────────────────────────────────────

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppTheme.glassFill,
          border: Border.all(color: AppTheme.glassBorder),
        ),
        child: Icon(icon, color: AppTheme.textSecondary, size: 20),
      ),
    );
  }
}