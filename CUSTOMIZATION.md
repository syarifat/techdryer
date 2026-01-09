# TechDryer - Customization Guide

## Overview
This guide helps you customize the TechDryer application for different industrial monitoring needs, branding requirements, and feature extensions.

## Branding Customization

### 1. App Name and Identity
```dart
// lib/main.dart
class TechDryerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Your Company Name', // Change app title
      theme: ThemeData(
        primarySwatch: Colors.blue, // Change primary color
        fontFamily: GoogleFonts.roboto().fontFamily, // Change font
      ),
      home: HomeScreen(),
    );
  }
}
```

### 2. Color Scheme Customization
```dart
// lib/constants/app_constants.dart
class AppColors {
  // Primary brand colors
  static const Color primaryGreen = Color(0xFF1976D2); // Change to your brand color
  static const Color secondaryOrange = Color(0xFFF57C00); // Change accent color
  
  // Background colors
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  
  // Text colors
  static const Color primaryText = Color(0xFF212121);
  static const Color secondaryText = Color(0xFF757575);
}
```

### 3. Typography Customization
```dart
// lib/constants/app_constants.dart
class AppTextStyles {
  // Change font family
  static String get fontFamily => GoogleFonts.openSans().fontFamily;
  
  // Customize text styles
  static const TextStyle headerStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
  );
  
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.secondaryText,
  );
}
```

### 4. Logo and Icons
```dart
// Add your logo assets to assets/images/
// Update pubspec.yaml:
flutter:
  assets:
    - assets/images/
    - assets/icons/

// Use in app:
Image.asset('assets/images/your_logo.png', height: 40)
```

## Machine Type Customization

### 1. Sensor Types and Labels
```dart
// lib/models/machine_data.dart
enum SensorType {
  temperature,
  humidity,
  pressure,     // Add new sensor types
  vibration,
  power,
  speed,
}

class SensorReading {
  final SensorType type;
  final double value;
  final String unit;
  final DateTime timestamp;
  
  // Add validation rules
  bool get isNormal {
    switch (type) {
      case SensorType.temperature:
        return value >= 20 && value <= 80; // Your normal range
      case SensorType.pressure:
        return value >= 1 && value <= 10;  // Your pressure range
      default:
        return true;
    }
  }
}
```

### 2. Machine Status Customization
```dart
// lib/models/machine_data.dart
enum MachineStatus {
  running,      // Replace NYALA
  stopped,      // Replace MATI
  maintenance,  // Add new statuses
  error,
  warning,
}

// Add status colors
extension MachineStatusExtension on MachineStatus {
  Color get color {
    switch (this) {
      case MachineStatus.running:
        return Colors.green;
      case MachineStatus.stopped:
        return Colors.grey;
      case MachineStatus.maintenance:
        return Colors.orange;
      case MachineStatus.error:
        return Colors.red;
      case MachineStatus.warning:
        return Colors.amber;
    }
  }
  
  String get displayName {
    switch (this) {
      case MachineStatus.running:
        return 'Online';      // Your preferred labels
      case MachineStatus.stopped:
        return 'Offline';
      // ... add other cases
    }
  }
}
```

## Dashboard Customization

### 1. Add New Sensor Cards
```dart
// lib/screens/dashboard_screen.dart
Widget _buildCustomSensorCard(String title, double value, String unit, Color color) {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: color.withOpacity(0.3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.bodyStyle),
        SizedBox(height: 8),
        Row(
          children: [
            Text(
              value.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(' $unit', style: AppTextStyles.bodyStyle),
          ],
        ),
      ],
    ),
  );
}
```

### 2. Custom Machine Layout
```dart
// lib/screens/dashboard_screen.dart
Widget _buildMachineGrid() {
  return GridView.builder(
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2, // Adjust for your machine count
      childAspectRatio: 1.2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
    ),
    itemCount: machines.length,
    itemBuilder: (context, index) {
      return _buildMachineCard(machines[index]);
    },
  );
}
```

## Chart Customization

### 1. Chart Types and Data
```dart
// lib/screens/statistics_screen.dart
Widget _buildBarChart(List<StatisticData> data) {
  return BarChart(
    BarChartData(
      barGroups: data.asMap().entries.map((entry) {
        return BarChartGroupData(
          x: entry.key,
          barRods: [
            BarChartRodData(
              toY: entry.value.temperature,
              color: AppColors.primaryGreen,
              width: 20,
            ),
          ],
        );
      }).toList(),
      // Customize other chart properties
    ),
  );
}

Widget _buildPieChart(Map<String, double> data) {
  return PieChart(
    PieChartData(
      sections: data.entries.map((entry) {
        return PieChartSectionData(
          value: entry.value,
          title: entry.key,
          color: _getColorForCategory(entry.key),
        );
      }).toList(),
    ),
  );
}
```

### 2. Real-time Chart Updates
```dart
// lib/screens/statistics_screen.dart
class StatisticsScreen extends StatefulWidget {
  @override
  _StatisticsScreenState createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  Timer? _timer;
  List<StatisticData> _realtimeData = [];
  
  @override
  void initState() {
    super.initState();
    _startRealTimeUpdates();
  }
  
  void _startRealTimeUpdates() {
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      setState(() {
        _realtimeData.add(_generateNewDataPoint());
        if (_realtimeData.length > 50) {
          _realtimeData.removeAt(0); // Keep last 50 points
        }
      });
    });
  }
  
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
```

## Data Source Integration

### 1. API Integration
```dart
// lib/services/api_service.dart
class ApiService {
  static const String baseUrl = 'https://your-api.com';
  
  static Future<List<MachineData>> fetchMachines() async {
    final response = await http.get(Uri.parse('$baseUrl/machines'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((json) => MachineData.fromJson(json)).toList();
    }
    throw Exception('Failed to fetch machines');
  }
  
  static Future<List<StatisticData>> fetchStatistics(String machineId) async {
    final response = await http.get(Uri.parse('$baseUrl/machines/$machineId/stats'));
    // Process response...
  }
}
```

### 2. WebSocket for Real-time Data
```dart
// lib/services/websocket_service.dart
class WebSocketService {
  IOWebSocketChannel? _channel;
  StreamController<MachineData> _controller = StreamController.broadcast();
  
  Stream<MachineData> get machineDataStream => _controller.stream;
  
  void connect() {
    _channel = IOWebSocketChannel.connect('ws://your-websocket-url');
    _channel!.stream.listen((data) {
      final machineData = MachineData.fromJson(json.decode(data));
      _controller.add(machineData);
    });
  }
  
  void disconnect() {
    _channel?.sink.close();
    _controller.close();
  }
}
```

### 3. Local Database (SQLite)
```dart
// lib/services/database_service.dart
class DatabaseService {
  static Database? _database;
  
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }
  
  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'techdryer.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE machines(id TEXT PRIMARY KEY, name TEXT, temperature REAL, humidity REAL, status TEXT, lastUpdated TEXT)',
        );
      },
    );
  }
  
  static Future<void> insertMachine(MachineData machine) async {
    final db = await database;
    await db.insert('machines', machine.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
```

## Notification System

### 1. Local Notifications
```dart
// Add flutter_local_notifications dependency
// lib/services/notification_service.dart
class NotificationService {
  static FlutterLocalNotificationsPlugin? _notificationsPlugin;
  
  static Future<void> initialize() async {
    _notificationsPlugin = FlutterLocalNotificationsPlugin();
    
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    
    final InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );
    
    await _notificationsPlugin!.initialize(initializationSettings);
  }
  
  static Future<void> showAlertNotification(String title, String body) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'alerts',
      'Machine Alerts',
      channelDescription: 'Notifications for machine status alerts',
      importance: Importance.high,
      priority: Priority.high,
    );
    
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );
    
    await _notificationsPlugin!.show(
      0,
      title,
      body,
      platformChannelSpecifics,
    );
  }
}
```

### 2. Alert Rules Engine
```dart
// lib/services/alert_service.dart
class AlertService {
  static List<AlertRule> _rules = [];
  
  static void addRule(AlertRule rule) {
    _rules.add(rule);
  }
  
  static void checkAlerts(MachineData data) {
    for (final rule in _rules) {
      if (rule.shouldTrigger(data)) {
        NotificationService.showAlertNotification(
          'Alert: ${data.name}',
          rule.message,
        );
      }
    }
  }
}

class AlertRule {
  final String name;
  final bool Function(MachineData) condition;
  final String message;
  
  AlertRule({
    required this.name,
    required this.condition,
    required this.message,
  });
  
  bool shouldTrigger(MachineData data) => condition(data);
}

// Usage example:
AlertService.addRule(AlertRule(
  name: 'High Temperature',
  condition: (data) => data.temperature > 80,
  message: 'Temperature exceeds safe limit!',
));
```

## Multi-language Support

### 1. Internationalization Setup
```yaml
# pubspec.yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: ^0.19.0

flutter:
  generate: true
```

### 2. Language Files
```dart
// lib/l10n/app_en.arb
{
  "appTitle": "TechDryer",
  "dashboard": "Dashboard",
  "statistics": "Statistics",
  "history": "History",
  "temperature": "Temperature",
  "humidity": "Humidity",
  "machineStatus": "Machine Status"
}

// lib/l10n/app_id.arb
{
  "appTitle": "TechDryer",
  "dashboard": "Dasbor",
  "statistics": "Statistik",
  "history": "Riwayat",
  "temperature": "Suhu",
  "humidity": "Kelembaban",
  "machineStatus": "Status Mesin"
}
```

## Advanced Features

### 1. User Authentication
```dart
// lib/services/auth_service.dart
class AuthService {
  static Future<bool> login(String username, String password) async {
    // Implement your authentication logic
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      body: {'username': username, 'password': password},
    );
    
    if (response.statusCode == 200) {
      final token = json.decode(response.body)['token'];
      await _saveToken(token);
      return true;
    }
    return false;
  }
  
  static Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }
}
```

### 2. Role-based Access Control
```dart
// lib/models/user.dart
enum UserRole { admin, operator, viewer }

class User {
  final String id;
  final String name;
  final UserRole role;
  
  bool canEditSettings() => role == UserRole.admin;
  bool canControlMachines() => role == UserRole.admin || role == UserRole.operator;
  bool canViewData() => true; // All roles can view
}
```

### 3. Data Export Features
```dart
// lib/services/export_service.dart
class ExportService {
  static Future<void> exportToCsv(List<StatisticData> data) async {
    String csv = 'Date,Temperature,Humidity\n';
    for (final item in data) {
      csv += '${item.date},${item.temperature},${item.humidity}\n';
    }
    
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/export.csv');
    await file.writeAsString(csv);
  }
  
  static Future<void> exportToPdf(List<MachineData> machines) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            children: machines.map((machine) => 
              pw.Text('${machine.name}: ${machine.temperature}°C')
            ).toList(),
          );
        },
      ),
    );
    
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/machines_report.pdf');
    await file.writeAsBytes(await pdf.save());
  }
}
```

This customization guide provides the foundation for adapting TechDryer to various industrial monitoring applications and organizational requirements.
