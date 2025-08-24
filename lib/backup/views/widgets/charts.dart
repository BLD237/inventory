// import 'package:flutter/material.dart';
// import 'package:inventory/core/class/chartsdata.dart';
// import 'package:charts_flutter/flutter.dart' as charts;

// class AppCharts extends StatelessWidget {
//   const AppCharts({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<Chartdata> barData = [
//       Chartdata('Jan', 55000),
//       Chartdata('Feb', 58000),
//       Chartdata('Mar', 45000),
//       Chartdata('Apr', 35000),
//       Chartdata('May', 42000),
//       Chartdata('Jun', 28000),
//       Chartdata('Jul', 54000),
//       Chartdata('Aug', 43000),
//       Chartdata('Sep', 70000),
//       Chartdata('Oct', 42000),
//       Chartdata('Nov', 50000),
//       Chartdata('Dec', 80000),   

//     ];
//     List<charts.Series<Chartdata, String>> barseries = [
//       charts.Series(
//           id: 'Bar',
//           data: barData,
//           domainFn: (Chartdata data, _) => data.category,
//           measureFn: (Chartdata data, _) => data.value)
//     ];
//     return Barcharts(seriesList: barseries, animate: false);
//   }
// }
// class Line extends StatelessWidget {
//   const Line({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

// class Barcharts extends StatelessWidget {
//   const Barcharts({required this.seriesList, required this.animate, super.key});
//   final List<charts.Series<dynamic, String>> seriesList;
//   final bool animate;

//   @override
//   Widget build(BuildContext context) {
//     return charts.BarChart(
//       seriesList,
//       animate: true,
//     );
//   }
// }
// class Linecharts extends StatelessWidget {
//   const Linecharts({required this.seriesList, required this.animate, super.key});
//   final List<charts.Series<dynamic, num>> seriesList;
//   final bool animate;

//   @override
//   Widget build(BuildContext context) {
//     return charts.LineChart(
//       seriesList,
//       animate: true,
//     );
//   }
// }
