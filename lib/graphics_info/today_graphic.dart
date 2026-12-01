import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TodayGraphic {

  late List<dynamic> allTemperatures;
  late List<dynamic> temperatures;
  late LineChart chart;

  TodayGraphic ({required this.allTemperatures});

  Padding getChart(day){

    if (day == 'TODAY'){
      temperatures = allTemperatures.sublist(0, 25);
    } else if (day == 'TOMORROW'){
      temperatures = allTemperatures.sublist(24, 49);
    } else if(day == 'DAY AFTER TOMORROW'){
      temperatures = allTemperatures.sublist(48, 73);
    }

    double minTemp = temperatures.reduce((a, b) => a < b ? a : b);
    double maxTemp = temperatures.reduce((a, b) => a > b ? a : b);
    
    double minY;
    double maxY;
    // 
    minTemp == minTemp.floor().toDouble() ? minY = minTemp - 1 : minY = minTemp.floor().toDouble();
    maxTemp == maxTemp.ceil().toDouble() ? maxY = maxTemp + 1 : maxY = maxTemp.ceil().toDouble();

    chart = LineChart(
      LineChartData(
        gridData: FlGridData(show: true, horizontalInterval: 1, ),
        titlesData: FlTitlesData(
          show: true,
          // Main title
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
            axisNameWidget: Text(
              'TEMPERATURE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold
              ),
            ),
            axisNameSize: 29, // Space for title
          ),
          // X Axys title
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  '${value.toInt().toString()}h',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                );
              },
              reservedSize: 30,
              interval: 5,
            ),
          ),
          // Y axis title
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Padding(
                  padding: EdgeInsets.only(right: 1),
                  child: Text(
                    '${value.toStringAsFixed(1)}º',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                );
              },
              reservedSize: 50,
              interval: 1,
            ),
          ),
          // Right margin
          rightTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
            axisNameSize: 20,
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(
            color: Colors.white,
            width: .3,
          ),
        ),
        maxX: (temperatures.length - 1).toDouble(),
        minY: minY, 
        maxY: maxY, 
        lineBarsData: [
          LineChartBarData(
            spots: temperatures.asMap().entries.map((entry) {
              int index = entry.key;
              double temp = entry.value;
              return FlSpot(index.toDouble(), temp);
            }).toList(),
            isCurved: true,
            color:Colors.orange,
            //dotData: FlDotData(show: true), //
            barWidth: 1,// linea entre los puntos
            belowBarData: BarAreaData(show: false), 
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) => 
                FlDotCirclePainter(
                  radius: 2,
                  color: const Color.fromARGB(255, 239, 220, 195),
                  strokeWidth: 2,
                  strokeColor: Colors.orange,
                ),
            ),
          ),
        ],
      )
    );

    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(height: 300, color: const Color.fromARGB(90, 6, 6, 6),
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, top: 1.0, right: 15.0, bottom: 8.0),
        child: chart,
      )),
    );

  }
}