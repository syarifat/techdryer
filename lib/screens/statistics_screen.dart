import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'dart:math';
import '../models/machine_data.dart';
import 'statistics_detail_screen.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  String selectedMonth = 'Agustus 2025';
  final List<String> availableMonths = ['Juli 2025', 'Agustus 2025'];
  
  // Generate data for dates 27 Juli - 3 Agustus
  late Map<DateTime, List<StatisticData>> monthlyData;

  @override
  void initState() {
    super.initState();
    _generateMonthlyData();
  }

  void _generateMonthlyData() {
    monthlyData = {};
    final random = Random();
    
    // Generate data for July 27-31, 2025
    for (int day = 27; day <= 31; day++) {
      final date = DateTime(2025, 7, day);
      monthlyData[date] = _generateDayData(date, random);
    }
    
    // Generate data for August 1-3, 2025
    for (int day = 1; day <= 3; day++) {
      final date = DateTime(2025, 8, day);
      monthlyData[date] = _generateDayData(date, random);
    }
  }

  List<StatisticData> _generateDayData(DateTime date, Random random) {
    final data = <StatisticData>[];
    for (int hour = 0; hour < 24; hour += 2) {
      final time = DateTime(date.year, date.month, date.day, hour);
      data.add(StatisticData(
        date: time,
        temperature: 45.0 + random.nextDouble() * 15.0, // 45-60°C
        humidity: 30.0 + random.nextDouble() * 20.0, // 30-50%
      ));
    }
    return data;
  }

  List<DateTime> get currentMonthDates {
    if (selectedMonth == 'Juli 2025') {
      return monthlyData.keys.where((date) => date.month == 7).toList()..sort();
    } else {
      return monthlyData.keys.where((date) => date.month == 8).toList()..sort();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2E7D32),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tobacco Dry Tech',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Halaman Statistik',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(
                              'Panduan Penggunaan',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                            ),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Aplikasi TechDryer digunakan untuk memonitor dan mengontrol mesin pengering tembakau secara real-time.\n',
                                    style: GoogleFonts.poppins(),
                                  ),
                                  Text(
                                    'Panduan Penggunaan Aplikasi:',
                                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(height: 4),
                                  Text('- Dashboard menampilkan status suhu, kelembaban, dan status mesin (NYALA/MATI).', style: GoogleFonts.poppins(fontSize: 13)),
                                  Text('- Tekan lingkaran status mesin untuk menghidupkan/mematikan mesin.', style: GoogleFonts.poppins(fontSize: 13)),
                                  Text('- Navigasi ke menu Statistik dan Riwayat untuk melihat data performa dan log aktivitas.', style: GoogleFonts.poppins(fontSize: 13)),
                                  SizedBox(height: 12),
                                  Text(
                                    'Panduan Penggunaan Mesin Oven:',
                                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(height: 4),
                                  Text('- Pastikan mesin terhubung ke listrik dan jaringan.', style: GoogleFonts.poppins(fontSize: 13)),
                                  Text('- Tekan tombol NYALA pada aplikasi untuk menyalakan mesin.', style: GoogleFonts.poppins(fontSize: 13)),
                                  Text('- Pantau suhu dan kelembaban secara berkala.', style: GoogleFonts.poppins(fontSize: 13)),
                                  Text('- Setelah proses pengeringan selesai, matikan mesin melalui aplikasi.', style: GoogleFonts.poppins(fontSize: 13)),
                                  Text('- Lakukan perawatan rutin sesuai jadwal maintenance.', style: GoogleFonts.poppins(fontSize: 13)),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: Text('Tutup', style: GoogleFonts.poppins()),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.help_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Main Content
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Month Filter
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E7D32),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedMonth,
                            dropdownColor: const Color(0xFF2E7D32),
                            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                            items: availableMonths.map((month) {
                              return DropdownMenuItem<String>(
                                value: month,
                                child: Center(
                                  child: Text(
                                    month,
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedMonth = value!;
                              });
                            },
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      Text(
                        'Data Harian - Klik untuk detail',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Charts Section
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.85,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                          itemCount: currentMonthDates.length,
                          itemBuilder: (context, index) {
                            final date = currentMonthDates[index];
                            final data = monthlyData[date]!;
                            return _buildDateCard(date, data);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateCard(DateTime date, List<StatisticData> data) {
    final formatter = DateFormat('dd MMM');
    final avgTemp = data.map((e) => e.temperature).reduce((a, b) => a + b) / data.length;
    final avgHumidity = data.map((e) => e.humidity).reduce((a, b) => a + b) / data.length;
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StatisticsDetailScreen(
              selectedDate: date,
              dayData: data,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey[200]!,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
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
                  formatter.format(date),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Mini chart
            Expanded(
              child: SizedBox(
                height: 80,
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: data.asMap().entries.map((entry) {
                          return FlSpot(entry.key.toDouble(), entry.value.temperature);
                        }).toList(),
                        isCurved: true,
                        color: Colors.orange,
                        barWidth: 2,
                        isStrokeCapRound: true,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          color: Colors.orange.withOpacity(0.1),
                        ),
                      ),
                    ],
                    minX: 0,
                    maxX: (data.length - 1).toDouble(),
                    minY: 40,
                    maxY: 65,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${avgTemp.toStringAsFixed(1)}°C',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange,
                      ),
                    ),
                    Text(
                      'Suhu avg',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${avgHumidity.toStringAsFixed(1)}%',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                    Text(
                      'RH avg',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
