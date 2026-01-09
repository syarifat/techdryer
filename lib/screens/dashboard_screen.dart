import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'dart:math';
import '../models/machine_data.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Timer? _dataTimer;
  late MachineData machineData;

  @override
  void initState() {
    super.initState();
    // Initialize data
    machineData = MachineData(
      id: '001',
      name: 'Mesin Pengering 01',
      temperature: 50.0,
      humidity: 35.0,
      status: MachineStatus.nyala,
      lastUpdated: DateTime.now(),
    );
    
    // Start updating data every 3 seconds
    _startDataUpdates();
  }

  @override
  void dispose() {
    _dataTimer?.cancel();
    super.dispose();
  }

  void _startDataUpdates() {
    _dataTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (machineData.status == MachineStatus.nyala) {
        setState(() {
          final random = Random();
          // Temperature varies between 45-60°C when machine is on
          machineData = machineData.copyWith(
            temperature: 45.0 + random.nextDouble() * 15.0,
            humidity: 30.0 + random.nextDouble() * 20.0, // 30-50%
            lastUpdated: DateTime.now(),
          );
        });
      }
    });
  }

  void _toggleMachineStatus() {
    setState(() {
      machineData = machineData.copyWith(
        status: machineData.status == MachineStatus.nyala 
            ? MachineStatus.mati 
            : MachineStatus.nyala,
        lastUpdated: DateTime.now(),
      );
    });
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
                        'Kontrol Mesin Saat Ini:',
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
                                    'Aplikasi Tobacco Dry Tech digunakan untuk memonitor dan mengontrol mesin pengering tembakau secara real-time.\n',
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
            
            // Main Content Area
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
                    children: [
                      // Status Cards Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatusCard(
                              '${machineData.humidity.toInt()}%',
                              'Humidity',
                              const Color(0xFFFFA726),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatusCard(
                              '${machineData.temperature.toInt()}°C',
                              'Temperature',
                              const Color(0xFFFFA726),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Machine Status Section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.grey[200]!,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Status Mesin:',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: _toggleMachineStatus,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: machineData.status == MachineStatus.nyala 
                                      ? const Color(0xFFFFA726) 
                                      : Colors.grey[400],
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: machineData.status == MachineStatus.nyala 
                                          ? const Color(0xFFFFA726).withOpacity(0.3)
                                          : Colors.grey.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        machineData.status == MachineStatus.nyala 
                                            ? Icons.power 
                                            : Icons.power_off,
                                        color: Colors.white,
                                        size: 32,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        machineData.status.displayName,
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tekan untuk mengubah status',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const Spacer(),
                      
                      // Bottom Info
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                      GestureDetector(
                        onTap: () async {
                          // Cek status koneksi jaringan
                          var connectivityResult = await Connectivity().checkConnectivity();
                          String status = '';
                          String detail = '';
                          if (connectivityResult == ConnectivityResult.mobile) {
                            status = 'Terhubung (Mobile Data)';
                            detail = 'Koneksi menggunakan data seluler.';
                          } else if (connectivityResult == ConnectivityResult.wifi) {
                            status = 'Terhubung (WiFi)';
                            detail = 'Koneksi menggunakan jaringan WiFi.';
                          } else if (connectivityResult == ConnectivityResult.ethernet) {
                            status = 'Terhubung (Ethernet)';
                            detail = 'Koneksi menggunakan kabel LAN.';
                          } else {
                            status = 'Tidak ada koneksi internet';
                            detail = 'Periksa jaringan Anda.';
                          }
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Status Jaringan', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(status, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 8),
                                  Text(detail, style: GoogleFonts.poppins()),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: Text('Tutup', style: GoogleFonts.poppins()),
                                ),
                              ],
                            ),
                          );
                        },
                        child: _buildBottomIcon(Icons.wifi, 'Jaringan'),
                      ),
                      GestureDetector(
                        onTap: () {
                          bool isDark = Theme.of(context).brightness == Brightness.dark;
                          String currentLang = 'Indonesia';
                          showDialog(
                            context: context,
                            builder: (context) => StatefulBuilder(
                              builder: (context, setState) => AlertDialog(
                                title: Text('Pengaturan', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text('Tema:', style: GoogleFonts.poppins()),
                                        const SizedBox(width: 12),
                                        Switch(
                                          value: isDark,
                                          onChanged: (val) {
                                            // Hanya demo, tidak mengubah tema global
                                            setState(() {
                                              isDark = val;
                                            });
                                          },
                                        ),
                                        Text(isDark ? 'Gelap' : 'Terang', style: GoogleFonts.poppins()),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Text('Bahasa:', style: GoogleFonts.poppins()),
                                        const SizedBox(width: 12),
                                        DropdownButton<String>(
                                          value: currentLang,
                                          items: ['Indonesia', 'English'].map((e) => DropdownMenuItem(value: e, child: Text(e, style: GoogleFonts.poppins()))).toList(),
                                          onChanged: (val) {
                                            setState(() {
                                              currentLang = val!;
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text('Pengaturan ini hanya simulasi.', style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(),
                                    child: Text('Tutup', style: GoogleFonts.poppins()),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        child: _buildBottomIcon(Icons.settings, 'Pengaturan'),
                      ),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Tentang Aplikasi', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Tobacco Dry Tech v1.0', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 8),
                                  Text('Aplikasi monitoring mesin pengering industri tembakau.', style: GoogleFonts.poppins()),
                                  const SizedBox(height: 12),
                                  Text('Developer:', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                                  Text('PT. Tobacco Dry Tech Nusantara', style: GoogleFonts.poppins()),
                                  const SizedBox(height: 8),
                                  Text('Kontak:', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                                  Text('support@tobaccodrytech.co.id', style: GoogleFonts.poppins()),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: Text('Tutup', style: GoogleFonts.poppins()),
                                ),
                              ],
                            ),
                          );
                        },
                        child: _buildBottomIcon(Icons.info_outline, 'Tentang'),
                      ),
                        ],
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

  Widget _buildStatusCard(String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF2E7D32),
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
