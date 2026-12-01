import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class WeekGraphic {

  late List<dynamic> minTemperatures;
  late List<dynamic> maxTemperatures;
  late List<dynamic> dates;
  List<String> parsedDates = [];
  late LineChart chart;

  WeekGraphic ({required this.minTemperatures, required this.maxTemperatures, required this.dates}){
    parseDates();
  }

  void parseDates(){
    
    for (int i = 0; i < 7; i++){
      String date = dates[i];
      parsedDates.add('${date.substring(8, 10)}/${date.substring(5, 7)}');
    }

  }
  
  List<String> getParsedDates() => parsedDates;

  Padding getChart(){

    double minTemp = minTemperatures.reduce((a, b) => a < b ? a : b);
    double maxTemp = maxTemperatures.reduce((a, b) => a > b ? a : b);
    
    double minY;
    double maxY;

    minTemp == minTemp.floor().toDouble() ? minY = minTemp - 1 : minY = minTemp.floor().toDouble();
    maxTemp == maxTemp.ceil().toDouble() ? maxY = maxTemp + 1 : maxY = maxTemp.ceil().toDouble();

    chart = LineChart(
      LineChartData(
        gridData: FlGridData(show: true, horizontalInterval: 1, ),
        titlesData: FlTitlesData(
          show: true,
          // Título superior
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
            axisNameWidget: Text(
              'Weekly Temperatures',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold
              ),
            ),
            axisNameSize: 29,
          ),
          // X title
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  parsedDates[value.toInt()],
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                );
              },
              reservedSize: 30,
              interval: 1,
            ),
          ),
          // Y axys title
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
            axisNameSize: 20, // Right margin space
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(
            color: Colors.white,
            width: .3,
          ),
        ),
        maxX: (minTemperatures.length - 1).toDouble(),
        minY: minY,
        maxY: maxY,
        lineBarsData: [
          LineChartBarData(
            spots: minTemperatures.asMap().entries.map((entry) {
              int index = entry.key;
              double temp = entry.value;
              return FlSpot(index.toDouble(), temp);
            }).toList(),
            isCurved: true,
            color:Colors.blue,
            //dotData: FlDotData(show: true),
            barWidth: 1,//line betewn points
            belowBarData: BarAreaData(show: false), // No mostrar el área bajo la línea
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) => 
                FlDotCirclePainter(
                  radius: 2,
                  color: const Color.fromARGB(255, 195, 206, 239),
                  strokeWidth: 2,
                  strokeColor: Colors.blue,
                ),
            ),
          ),
          LineChartBarData(
            spots: maxTemperatures.asMap().entries.map((entry) {
              int index = entry.key;
              double temp = entry.value;
              return FlSpot(index.toDouble(), temp);
            }).toList(),
            isCurved: true,
            color:Colors.red,
            //dotData: FlDotData(show: true), // Mostrar los puntos
            barWidth: 1,
            belowBarData: BarAreaData(show: false),
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) => 
                FlDotCirclePainter(
                  radius: 2,
                  color: const Color.fromARGB(255, 239, 195, 195),
                  strokeWidth: 2,
                  strokeColor: Colors.red,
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