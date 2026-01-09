# TechDryer - Aplikasi Monitoring Mesin Pengering

Aplikasi mobile monitoring mesin pengering industri dengan antarmuka yang user-friendly dan fitur lengkap.

## 🚀 Fitur Utama

### 1. Dashboard Utama (Halaman Utama)
- **Monitoring Real-time**: Suhu dan kelembaban mesin
- **Status Mesin**: Indikator visual NYALA/MATI
- **Kontrol Navigasi**: Akses cepat ke pengaturan dan informasi

### 2. Halaman Statistik
- **Grafik Performa**: Chart interaktif dengan fl_chart
- **Data Multi-hari**: Statistik untuk beberapa hari (28-30 Mei 2025)
- **Visualisasi Data**: Grafik suhu dan kelembaban dengan tampilan yang menarik

### 3. Halaman Riwayat
- **Riwayat Komponen**: Status komponen mesin (sensor, motor, dll)
- **Log Suhu & Kelembaban**: Data historis per jam
- **Timeline Aktivitas**: Catatan lengkap aktivitas mesin dengan timestamp

## 🎨 Desain & UI

### Warna Tema
- **Primary**: Green (#2E7D32) - Tema utama aplikasi
- **Secondary**: Orange (#FFA726) - Kartu status dan aksen
- **Background**: White dan Grey tones

### Typography
- **Font**: Google Fonts Poppins
- **Hierarchy**: Jelas dengan berbagai ukuran dan weight

### Layout
- **Bottom Navigation**: 3 tab utama dengan ikon yang jelas
- **Card Design**: Desain kartu modern dengan shadow dan border radius
- **Responsive**: Mendukung berbagai ukuran layar

## 📱 Struktur Aplikasi

```
lib/
├── main.dart                 # Entry point aplikasi
├── constants/
│   └── app_constants.dart    # Konstanta warna, ukuran, dan string
├── models/
│   └── machine_data.dart     # Model data mesin dan enums
├── screens/
│   ├── home_screen.dart      # Bottom navigation controller
│   ├── dashboard_screen.dart # Halaman utama monitoring
│   ├── statistics_screen.dart# Halaman grafik statistik
│   └── history_screen.dart   # Halaman riwayat dan log
└── widgets/
    └── (custom widgets jika diperlukan)
```

## 🛠️ Dependencies

```yaml
dependencies:
  flutter: ^3.32.8
  cupertino_icons: ^1.0.8
  fl_chart: ^0.68.0          # Library untuk charts/grafik
  intl: ^0.19.0              # Formatting tanggal dan angka
  google_fonts: ^6.2.1      # Google Fonts untuk typography
```

## 📊 Data Dummy

Aplikasi menggunakan data dummy yang realistic untuk demonstrasi:

### Sensor Data
- **Suhu**: 45-58°C (range operasional normal)
- **Kelembaban**: 30-45% (variasi natural)
- **Status**: NYALA/MATI dengan logika yang masuk akal

### Historical Data
- **Timeline**: 24 jam operasional (08:00 - 20:00)
- **Events**: Start, normal operation, warnings, maintenance, shutdown
- **Components**: Temp sensor, humidity sensor, fan motor, heating element, control board

## 🎯 Fitur Sesuai Figma

Aplikasi ini dibuat untuk menyerupai desain Figma dengan fitur:

1. **Header dengan branding "OBBITTO - TECH"**
2. **Status cards dengan warna orange**
3. **Circular status indicator**
4. **Chart visualizations**
5. **Tabular data displays**
6. **Timeline interface**
7. **Responsive bottom navigation**

## 🚀 Cara Menjalankan

### Prerequisites
- Flutter SDK 3.32.8 atau lebih baru
- Dart 3.8.1 atau lebih baru

### Instalasi
```bash
# Clone repository
git clone <repository-url>
cd techdryer

# Install dependencies
flutter pub get

# Jalankan aplikasi
flutter run
```

### Build untuk Platform Lain
```bash
# Build web
flutter build web

# Build APK (perlu Android SDK)
flutter build apk

# Build untuk iOS (perlu Xcode di macOS)
flutter build ios
```

## 🌐 Demo Web

Aplikasi dapat dijalankan sebagai web app:
```bash
# Build web
flutter build web

# Serve dengan HTTP server
cd build/web
python3 -m http.server 8081

# Buka di browser: http://localhost:8081
```

## 📈 Pengembangan Selanjutnya

### Fitur yang Bisa Ditambahkan
1. **Real-time Data**: Integrasi dengan IoT sensors
2. **Push Notifications**: Alert untuk anomali
3. **Data Export**: Export data ke Excel/PDF
4. **Multi-machine Support**: Monitor multiple machines
5. **User Authentication**: Login dan role-based access
6. **Remote Control**: Kontrol mesin dari jarak jauh
7. **Predictive Maintenance**: AI untuk prediksi maintenance

### Improvements
1. **State Management**: Implementasi Provider/Bloc
2. **Local Storage**: Simpan data offline dengan SQLite
3. **API Integration**: Connect ke backend server
4. **Testing**: Unit dan widget tests
5. **Performance**: Optimisasi loading dan memory usage

## 📝 Catatan Teknis

### Responsive Design
- Menggunakan Flexible dan Expanded widgets
- Media query untuk adaptasi ukuran layar
- Safe area untuk notch handling

### Performance
- Efficient list rendering dengan ListView
- Image optimization dan caching
- Lazy loading untuk data besar

### Accessibility
- Semantic labels untuk screen readers
- Color contrast yang baik
- Touch target size yang adequate

## 🎨 Style Guide

### Colors
```dart
primary: Color(0xFF2E7D32)     // Green
secondary: Color(0xFFFFA726)   // Orange
background: Color(0xFFF5F5F5)  // Light grey
surface: Colors.white          // White
```

### Typography
```dart
Headlines: Poppins 16-20px, FontWeight.w600
Body: Poppins 12-14px, FontWeight.normal
Captions: Poppins 10-12px, FontWeight.normal
```

### Spacing
```dart
XS: 4px, S: 8px, M: 16px, L: 20px, XL: 24px
```

## 🏗️ Arsitektur

Aplikasi menggunakan arsitektur simple tapi terstruktur:
- **Separation of Concerns**: Models, Screens, Widgets terpisah
- **Reusable Components**: Widget yang dapat digunakan ulang
- **Clean Code**: Readable dan maintainable
- **Modular Design**: Easy to extend dan modify

## 📱 Platform Support

- ✅ **Android**: APK build ready
- ✅ **iOS**: iOS build ready (perlu Xcode)
- ✅ **Web**: Progressive Web App support
- ✅ **Desktop**: Linux, Windows, macOS

Aplikasi TechDryer siap untuk deployment dan dapat dikustomisasi sesuai kebutuhan spesifik monitoring mesin industri.
