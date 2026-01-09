class MachineData {
  final String id;
  final String name;
  final double temperature;
  final double humidity;
  final MachineStatus status;
  final DateTime lastUpdated;

  MachineData({
    required this.id,
    required this.name,
    required this.temperature,
    required this.humidity,
    required this.status,
    required this.lastUpdated,
  });

  MachineData copyWith({
    String? id,
    String? name,
    double? temperature,
    double? humidity,
    MachineStatus? status,
    DateTime? lastUpdated,
  }) {
    return MachineData(
      id: id ?? this.id,
      name: name ?? this.name,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      status: status ?? this.status,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

enum MachineStatus {
  nyala,
  mati,
}

extension MachineStatusExtension on MachineStatus {
  String get displayName {
    switch (this) {
      case MachineStatus.nyala:
        return 'NYALA';
      case MachineStatus.mati:
        return 'MATI';
    }
  }
}

class StatisticData {
  final DateTime date;
  final double temperature;
  final double humidity;

  StatisticData({
    required this.date,
    required this.temperature,
    required this.humidity,
  });
}

class HistoryData {
  final DateTime date;
  final String status;
  final String description;

  HistoryData({
    required this.date,
    required this.status,
    required this.description,
  });
}
