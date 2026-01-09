# TechDryer - Technical Documentation

## Project Structure

### Core Files
- `lib/main.dart` - Application entry point with MaterialApp configuration
- `lib/models/machine_data.dart` - Data models for machine sensors and history
- `lib/constants/app_constants.dart` - Application constants (colors, sizes, strings)

### Screens
- `lib/screens/home_screen.dart` - Bottom navigation container
- `lib/screens/dashboard_screen.dart` - Main monitoring dashboard
- `lib/screens/statistics_screen.dart` - Charts and graphs
- `lib/screens/history_screen.dart` - Activity logs and component status

## Key Features Implementation

### 1. Dashboard Screen (Main Monitoring)
```dart
// Real-time sensor display
Widget _buildStatusCard(String value, String label, Color color)

// Machine status indicator
Container with circular design showing NYALA/MATI status

// Bottom navigation icons
_buildBottomIcon(IconData icon, String label)
```

### 2. Statistics Screen (Charts)
```dart
// Interactive line charts using fl_chart
LineChart with multiple data series for temperature and humidity

// Date selection
Dynamic chart display for different dates (28-30 May 2025)

// Data visualization
Color-coded lines with gradient fills and interactive points
```

### 3. History Screen (Logs & Timeline)
```dart
// Component status table
_buildComponentRow() for displaying OK/ERROR status

// Temperature & humidity logs
_buildTemperatureRow() for historical data display

// Activity timeline
_buildHistoryItem() with status icons and timestamps
```

## Data Models

### MachineData
```dart
class MachineData {
  final String id;
  final String name;
  final double temperature;
  final double humidity;
  final MachineStatus status;
  final DateTime lastUpdated;
}

enum MachineStatus { nyala, mati }
```

### StatisticData
```dart
class StatisticData {
  final DateTime date;
  final double temperature;
  final double humidity;
}
```

### HistoryData
```dart
class HistoryData {
  final DateTime date;
  final String status;
  final String description;
}
```

## UI Components

### Color Scheme
- Primary Green: #2E7D32 (header, navigation)
- Secondary Orange: #FFA726 (status cards, data sections)
- Background: White with light grey accents
- Text: Dark grey hierarchy

### Typography
- Font Family: Google Fonts Poppins
- Headers: 16-20px, weight 600
- Body: 12-14px, weight normal
- Captions: 10-12px

### Layout Patterns
- Card-based design with rounded corners
- Consistent padding and margins
- Responsive grid layouts
- Bottom navigation with 3 tabs

## Dependencies Used

### Core Flutter
- `flutter: sdk: flutter`
- `cupertino_icons: ^1.0.8`

### Charts & Visualization
- `fl_chart: ^0.68.0` - Line charts for statistics

### Typography & Theming
- `google_fonts: ^6.2.1` - Poppins font family

### Utilities
- `intl: ^0.19.0` - Date/time formatting

## Performance Considerations

### Widget Optimization
- StatefulWidget only where state changes needed
- Const constructors for static widgets
- Efficient ListView rendering

### Memory Management
- Dummy data generation on-demand
- No heavy image assets
- Minimal state storage

### Responsive Design
- Flexible and Expanded widgets
- MediaQuery for screen adaptation
- SafeArea for notch handling

## Build Configurations

### Web Build
```bash
flutter build web
# Generates optimized web bundle in build/web/
# Can be served with any HTTP server
```

### Android Build
```bash
flutter build apk --release
# Requires Android SDK setup
# Generates APK in build/app/outputs/flutter-apk/
```

### iOS Build
```bash
flutter build ios --release
# Requires Xcode and iOS development setup
# Generates iOS app bundle
```

## Testing Strategy

### Unit Tests
- Model validation tests
- Utility function tests
- Data formatting tests

### Widget Tests
- Screen rendering tests
- Navigation flow tests
- User interaction tests

### Integration Tests
- Full app flow testing
- Platform-specific testing
- Performance benchmarking

## Deployment Options

### Web Deployment
1. Build web version: `flutter build web`
2. Deploy to hosting service (Firebase, Netlify, Vercel)
3. Configure PWA settings for mobile-like experience

### Mobile App Stores
1. Android: Build APK/AAB and upload to Play Store
2. iOS: Build IPA and upload to App Store Connect
3. Configure app metadata and screenshots

### Enterprise Distribution
1. Internal app distribution
2. Custom branding and configuration
3. Backend integration for real sensor data

## Future Enhancements

### Real-time Data Integration
- WebSocket connections for live updates
- MQTT integration for IoT sensors
- Real-time alerts and notifications

### Advanced Analytics
- Predictive maintenance algorithms
- Historical trend analysis
- Performance optimization suggestions

### Multi-platform Features
- Desktop app versions
- Watch app companion
- Tablet-optimized layouts

## Security Considerations

### Data Protection
- Local data encryption
- Secure API communications
- User authentication implementation

### Industrial Standards
- OT/IT network separation
- Secure sensor communications
- Audit logging capabilities

## Maintenance Guidelines

### Code Quality
- Regular dependency updates
- Code review processes
- Documentation maintenance

### Performance Monitoring
- App performance metrics
- User experience analytics
- Error tracking and reporting

This technical documentation provides the foundation for maintaining and extending the TechDryer application.
