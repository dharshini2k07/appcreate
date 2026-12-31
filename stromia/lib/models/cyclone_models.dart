enum AlertSeverity { low, moderate, severe, extreme }

class CycloneAlert {
  final String id;
  final String stormName;
  final String category;
  final AlertSeverity severity;
  final int windSpeedKmh;
  final int pressureHpa;
  final String etaLandfall;
  final String affectedRegion;
  final String advisory;

  const CycloneAlert({
    required this.id,
    required this.stormName,
    required this.category,
    required this.severity,
    required this.windSpeedKmh,
    required this.pressureHpa,
    required this.etaLandfall,
    required this.affectedRegion,
    required this.advisory,
  });
}

class CycloneShelter {
  final String id;
  final String name;
  final String address;
  final double distanceKm;
  final int capacity;
  final int occupied;
  final List<String> facilities;
  final bool isOpen;

  const CycloneShelter({
    required this.id,
    required this.name,
    required this.address,
    required this.distanceKm,
    required this.capacity,
    required this.occupied,
    required this.facilities,
    required this.isOpen,
  });

  int get availableSpots => capacity - occupied;
}

class ChecklistItem {
  final String id;
  final String title;
  final String phase;
  bool isCompleted;

  ChecklistItem({
    required this.id,
    required this.title,
    required this.phase,
    this.isCompleted = false,
  });
}

class EmergencyContact {
  final String name;
  final String number;
  final String description;

  const EmergencyContact({
    required this.name,
    required this.number,
    required this.description,
  });
}
