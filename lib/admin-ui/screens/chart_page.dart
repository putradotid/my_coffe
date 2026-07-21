import 'dart:convert';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class ChartPageContent extends StatefulWidget {
  const ChartPageContent({super.key});

  @override
  State<ChartPageContent> createState() => _ChartPageContentState();
}

class _ChartPageContentState extends State<ChartPageContent> {
  List<dynamic> grafikHarian = [];
  List<dynamic> jamTersibuk = [];
  bool isLoading = true;

  String selectedMonth = '06';
  String selectedYear = '2025';

  final List<String> months = [
    '01',
    '02',
    '03',
    '04',
    '05',
    '06',
    '07',
    '08',
    '09',
    '10',
    '11',
    '12',
  ];
  final List<String> years = ['2024', '2025'];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      grafikHarian.clear();
      jamTersibuk.clear();
    });

    try {
      final res1 = await http.get(
        Uri.parse(
          'https://4cf8-160-19-86-137.ngrok-free.app/api/trafikharian/grafikbybulan/$selectedMonth/$selectedYear',
        ),
      );
      final res2 = await http.get(
        Uri.parse(
          'https://4cf8-160-19-86-137.ngrok-free.app/api/trafikharian/jamtersibukbybulan/$selectedMonth/$selectedYear',
        ),
      );

      if (res1.statusCode == 200) {
        grafikHarian = jsonDecode(res1.body);
      }

      if (res2.statusCode == 200) {
        jamTersibuk = jsonDecode(res2.body);
      }
    } catch (e) {
      print('❌ Error: $e');
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Data Grafik Coffee Shop',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _buildDropdown(),

          const SizedBox(height: 24),

          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else if (grafikHarian.isEmpty && jamTersibuk.isEmpty)
            const Center(
              child: Column(
                children: [
                  Icon(Icons.info_outline, size: 48, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Tidak ada data untuk bulan & tahun yang dipilih.',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
          else ...[
            _buildChartSection(
              title: 'Jumlah Pesanan per Hari',
              chart: _buildChartWrapper(_buildBarChart(grafikHarian)),
              footer: _buildTotalPesanan(grafikHarian),
            ),
            const SizedBox(height: 32),
            _buildChartSection(
              title: 'Total Pendapatan per Hari',
              chart: _buildChartWrapper(_buildBarChartPendapatan(grafikHarian)),
              footer: _buildTotalPendapatan(grafikHarian),
            ),
            const SizedBox(height: 32),
            _buildChartSection(
              title: 'Jam Tersibuk',
              chart: _buildChartWrapper(_buildJamTersibukChart(jamTersibuk)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return Row(
      children: [
        const Text('Bulan:'),
        const SizedBox(width: 8),
        DropdownButton<String>(
          value: selectedMonth,
          items:
              months
                  .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                  .toList(),
          onChanged: (value) {
            setState(() => selectedMonth = value!);
            fetchData();
          },
        ),
        const SizedBox(width: 24),
        const Text('Tahun:'),
        const SizedBox(width: 8),
        DropdownButton<String>(
          value: selectedYear,
          items:
              years
                  .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                  .toList(),
          onChanged: (value) {
            setState(() => selectedYear = value!);
            fetchData();
          },
        ),
      ],
    );
  }

  Widget _buildChartSection({
    required String title,
    required Widget chart,
    Widget? footer,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        SizedBox(height: 250, child: chart),
        if (footer != null) ...[const SizedBox(height: 8), footer],
      ],
    );
  }

  Widget _buildChartWrapper(Widget chart) {
    final width = (grafikHarian.length * 40).clamp(300, 1000).toDouble();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(width: width, height: 250, child: chart),
    );
  }

  Widget _buildBarChart(List data) {
    List<BarChartGroupData> groups = [];
    Map<int, String> xLabels = {};

    for (int i = 0; i < data.length; i++) {
      final d = data[i];
      final y = double.tryParse(d['total_pesanan'].toString()) ?? 0;
      final label = d['tanggal'].substring(5);
      groups.add(_makeBarGroup(i, y, Colors.blue.shade300));
      xLabels[i] = label;
    }

    return BarChart(
      BarChartData(
        barGroups: groups,
        titlesData: _buildTitles(xLabels),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(
          show: true,
          border: const Border(bottom: BorderSide(color: Colors.grey)),
        ),
      ),
    );
  }

  Widget _buildBarChartPendapatan(List data) {
    List<BarChartGroupData> groups = [];
    Map<int, String> xLabels = {};

    for (int i = 0; i < data.length; i++) {
      final d = data[i];
      final y = (double.tryParse(d['total_pendapatan'].toString()) ?? 0) / 1000;
      final label = d['tanggal'].substring(5);
      groups.add(_makeBarGroup(i, y, Colors.purple.shade300));
      xLabels[i] = label;
    }

    return BarChart(
      BarChartData(
        barGroups: groups,
        titlesData: _buildTitles(xLabels, isCurrencyCompact: true),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(
          show: true,
          border: const Border(bottom: BorderSide(color: Colors.grey)),
        ),
      ),
    );
  }

  Widget _buildJamTersibukChart(List data) {
    List<BarChartGroupData> groups = [];
    Map<int, String> xLabels = {};

    for (int i = 0; i < data.length; i++) {
      final j = data[i];
      final y = double.tryParse(j['total'].toString()) ?? 0;
      final label = '${j['jam'].toString().padLeft(2, '0')}:00';
      groups.add(_makeBarGroup(i, y, Colors.orange.shade300));
      xLabels[i] = label;
    }

    return BarChart(
      BarChartData(
        barGroups: groups,
        titlesData: _buildTitles(xLabels),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(
          show: true,
          border: const Border(bottom: BorderSide(color: Colors.grey)),
        ),
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 15,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  FlTitlesData _buildTitles(
    Map<int, String> xLabels, {
    bool isCurrencyCompact = false,
  }) {
    return FlTitlesData(
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          getTitlesWidget:
              (value, meta) => Text(
                xLabels[value.toInt()] ?? '',
                style: const TextStyle(fontSize: 10),
              ),
        ),
      ),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 40,
          getTitlesWidget: (value, meta) {
            final label =
                isCurrencyCompact
                    ? NumberFormat.compact(
                      locale: 'id_ID',
                    ).format((value * 1000).toInt())
                    : value.toInt().toString();
            return Text(label, style: const TextStyle(fontSize: 10));
          },
        ),
      ),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }

  Widget _buildTotalPesanan(List data) {
    final total = data.fold<int>(
      0,
      (sum, e) => sum + (int.tryParse(e['total_pesanan'].toString()) ?? 0),
    );
    return Text('Total pesanan bulan ini: $total');
  }

  Widget _buildTotalPendapatan(List data) {
    final total = data.fold<double>(
      0,
      (sum, e) =>
          sum + (double.tryParse(e['total_pendapatan'].toString()) ?? 0),
    );
    return Text('Total pendapatan bulan ini: Rp ${total.toStringAsFixed(0)}');
  }
}
