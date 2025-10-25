import 'package:fitness_tracking_app/datetime/date_time.dart';
import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';

class MyHeatMap extends StatelessWidget {
  final Map<DateTime, int>? datasets;
  final String startDateYYYYMMDD;

  const MyHeatMap({
    super.key,
    required this.datasets,
    required this.startDateYYYYMMDD,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: HeatMap(
        startDate: createDateTimeObject(startDateYYYYMMDD),
        endDate: DateTime.now().add(const Duration(days: 31)),
        datasets: datasets ?? {}, // Avoid null error
        colorMode: ColorMode.color,
        colorsets: {
          1: const Color.fromARGB(255, 143, 240, 149),
          2: Colors.green,
          3: Colors.green.shade800,
        },
        defaultColor: Colors.amber,
        textColor: Colors.black,
        fontSize: 15,
        showColorTip: false,
        showText: true,
        scrollable: true,
        size: 28,
      ),
    );
  }
}
