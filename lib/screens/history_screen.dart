import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/machine_data.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String selectedMonth = 'Juli 2025';
  final List<String> availableMonths = ['Juli 2025', 'Agustus 2025'];
  DateTime? _selectedDate;
  
  late Map<DateTime, List<HistoryData>> monthlyHistoryData;
  
  @override
  void initState() {
    super.initState();
    _generateHistoryData();
    _selectedDate = DateTime(2025, 7, 27); // Default to first date
  }
  
  void _generateHistoryData() {
    monthlyHistoryData = {};
    
    // Generate data for July 27 - August 3, 2025
    for (int i = 0; i < 8; i++) {
      final date = DateTime(2025, 7, 27 + i);
      final dateKey = DateTime(date.year, date.month, date.day);
      
      // Generate daily history events
      final dailyHistory = <HistoryData>[
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 8, 0),
          status: 'Nyala',
          description: 'Mesin dinyalakan secara otomatis',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 8, 15),
          status: 'Normal',
          description: 'Suhu mencapai target 50°C',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 10, 30),
          status: 'Peringatan',
          description: 'Kelembaban tinggi 45%',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 12, 0),
          status: 'Normal',
          description: 'Kelembaban kembali normal 35%',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 14, 30),
          status: 'Maintenance',
          description: 'Pemeliharaan rutin terjadwal',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 16, 0),
          status: 'Nyala',
          description: 'Mesin kembali beroperasi',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 18, 30),
          status: 'Normal',
          description: 'Operasi berjalan normal',
        ),
        HistoryData(
          date: DateTime(date.year, date.month, date.day, 20, 0),
          status: 'Mati',
          description: 'Mesin dimatikan - akhir shift',
        ),
      ];
      
      monthlyHistoryData[dateKey] = dailyHistory;
    }
  }
  
  List<DateTime> get currentMonthDates {
    if (selectedMonth == 'Juli 2025') {
      return [
        DateTime(2025, 7, 27),
        DateTime(2025, 7, 28),
        DateTime(2025, 7, 29),
        DateTime(2025, 7, 30),
        DateTime(2025, 7, 31),
      ];
    } else {
      return [
        DateTime(2025, 8, 1),
        DateTime(2025, 8, 2),
        DateTime(2025, 8, 3),
      ];
    }
  }
  
  // Dummy history data - keeping for backward compatibility
  final List<HistoryData> historyData = [
    HistoryData(
      date: DateTime(2025, 5, 28, 8, 0),
      status: 'Nyala',
      description: 'Mesin dinyalakan secara otomatis',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 8, 15),
      status: 'Normal',
      description: 'Suhu mencapai target 50°C',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 10, 30),
      status: 'Peringatan',
      description: 'Kelembaban tinggi 45%',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 12, 0),
      status: 'Normal',
      description: 'Kelembaban kembali normal 35%',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 14, 30),
      status: 'Maintenance',
      description: 'Pemeliharaan rutin terjadwal',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 16, 0),
      status: 'Nyala',
      description: 'Mesin kembali beroperasi',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 18, 30),
      status: 'Normal',
      description: 'Operasi berjalan normal',
    ),
    HistoryData(
      date: DateTime(2025, 5, 28, 20, 0),
      status: 'Mati',
      description: 'Mesin dimatikan - akhir shift',
    ),
  ];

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
                        'Halaman Riwayat Mesin',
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
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Month Filter
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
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
                                // Reset selected date to first date of new month
                                _selectedDate = currentMonthDates.first;
                              });
                            },
                          ),
                        ),
                      ),
                      
                      // Date Selection
                      Container(
                        margin: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pilih Tanggal',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 60,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: currentMonthDates.length,
                                itemBuilder: (context, index) {
                                  final date = currentMonthDates[index];
                                  final formatter = DateFormat('dd MMM');
                                  final isSelected = _selectedDate == date;
                                  
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedDate = date;
                                      });
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(right: 12),
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[200],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Center(
                                        child: Text(
                                          formatter.format(date),
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: isSelected ? Colors.white : Colors.grey[700],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Riwayat Komponen Section
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFA726),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Riwayat Komponen',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildComponentRow('Temp Sens', '✓ OK', '✓ OK'),
                            _buildComponentRow('Humid Sens', '✓ OK', '✓ OK'),
                            _buildComponentRow('Fan Motor', '✓ OK', '✓ OK'),
                            _buildComponentRow('Heat Element', '✓ OK', '✓ OK'),
                            _buildComponentRow('Control Board', '✓ OK', '✓ OK'),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Riwayat Suhu & Kelembapan Section
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFA726),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Riwayat Suhu & Kelembapan',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildTemperatureRow('08:00', '45°C', '30%'),
                            _buildTemperatureRow('10:00', '50°C', '35%'),
                            _buildTemperatureRow('12:00', '55°C', '40%'),
                            _buildTemperatureRow('14:00', '52°C', '38%'),
                            _buildTemperatureRow('16:00', '48°C', '32%'),
                            _buildTemperatureRow('18:00', '50°C', '35%'),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // History Timeline
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Riwayat Aktivitas',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[800],
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...(_selectedDate != null && monthlyHistoryData.containsKey(_selectedDate)
                                ? monthlyHistoryData[_selectedDate]!
                                : historyData)
                                .map((history) => _buildHistoryItem(history))
                                .toList(),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 80),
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

  Widget _buildComponentRow(String component, String status1, String status2) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              component,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Text(
              status1,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Text(
              status2,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemperatureRow(String time, String temp, String humidity) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              time,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Text(
              temp,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Text(
              humidity,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(HistoryData history) {
    Color statusColor;
    IconData statusIcon;
    
    switch (history.status.toLowerCase()) {
      case 'nyala':
        statusColor = Colors.green;
        statusIcon = Icons.power_settings_new;
        break;
      case 'mati':
        statusColor = Colors.red;
        statusIcon = Icons.power_off;
        break;
      case 'peringatan':
        statusColor = Colors.orange;
        statusIcon = Icons.warning;
        break;
      case 'maintenance':
        statusColor = Colors.blue;
        statusIcon = Icons.build;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.info;
    }
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              statusIcon,
              color: statusColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      history.status,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                    Text(
                      DateFormat('HH:mm').format(history.date),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  history.description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
