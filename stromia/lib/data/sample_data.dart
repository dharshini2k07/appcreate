import '../models/cyclone_models.dart';

class SampleCycloneData {
  static const CycloneAlert activeAlert = CycloneAlert(
    id: 'CYC-2026-04',
    stormName: 'Cyclone Vayu',
    category: 'Category 3 Severe',
    severity: AlertSeverity.severe,
    windSpeedKmh: 165,
    pressureHpa: 958,
    etaLandfall: '6 hrs 30 mins',
    affectedRegion: 'Coastal Belt & Harbor Districts',
    advisory:
        'Evacuate low-lying coastal zones immediately. Secure loose outdoor items and move to designated cyclone shelters before wind speeds intensify.',
  );

  static const List<CycloneShelter> shelters = [
    CycloneShelter(
      id: 'SH-01',
      name: 'Central High School Shelter',
      address: '14 Harbor Road, Sector 2',
      distanceKm: 1.2,
      capacity: 400,
      occupied: 245,
      facilities: ['Medical Aid', 'Backup Power', 'Drinking Water'],
      isOpen: true,
    ),
    CycloneShelter(
      id: 'SH-02',
      name: 'Municipal Community Hall',
      address: '88 Gandhi Avenue, East Zone',
      distanceKm: 2.8,
      capacity: 250,
      occupied: 190,
      facilities: ['Food Packets', 'Drinking Water', 'First Aid'],
      isOpen: true,
    ),
    CycloneShelter(
      id: 'SH-03',
      name: 'District Sports Complex',
      address: '5 Stadium Link Road',
      distanceKm: 4.5,
      capacity: 800,
      occupied: 310,
      facilities: ['Medical Aid', 'Backup Power', 'Sanitation', 'Food'],
      isOpen: true,
    ),
    CycloneShelter(
      id: 'SH-04',
      name: 'North Pier Relief Center',
      address: '22 Dockyard Street',
      distanceKm: 5.1,
      capacity: 150,
      occupied: 150,
      facilities: ['Drinking Water', 'First Aid'],
      isOpen: false,
    ),
  ];

  static List<ChecklistItem> initialChecklist() => [
        ChecklistItem(
          id: 'CHK-1',
          title: 'Drinking Water (3-day supply)',
          phase: 'Emergency Kit',
        ),
        ChecklistItem(
          id: 'CHK-2',
          title: 'Dry & Non-Perishable Food',
          phase: 'Emergency Kit',
        ),
        ChecklistItem(
          id: 'CHK-3',
          title: 'Torch / Flashlight with Extra Batteries',
          phase: 'Emergency Kit',
        ),
        ChecklistItem(
          id: 'CHK-4',
          title: 'Essential Medicines & Prescriptions',
          phase: 'Emergency Kit',
        ),
        ChecklistItem(
          id: 'CHK-5',
          title: 'First Aid Kit',
          phase: 'Emergency Kit',
        ),
        ChecklistItem(
          id: 'CHK-6',
          title: 'Charge phones, power banks, and emergency radio',
          phase: 'Before',
        ),
        ChecklistItem(
          id: 'CHK-7',
          title: 'Secure windows, doors, and loose outdoor objects',
          phase: 'Before',
        ),
        ChecklistItem(
          id: 'CHK-8',
          title: 'Keep ID documents in a waterproof bag',
          phase: 'Before',
        ),
      ];

  static const List<EmergencyContact> contacts = [
    EmergencyContact(
      name: 'National Emergency Helpline',
      number: '112',
      description: 'Police, Fire & Immediate Disaster Response',
    ),
    EmergencyContact(
      name: 'Medical Ambulance',
      number: '108',
      description: 'Emergency medical transport & trauma care',
    ),
    EmergencyContact(
      name: 'Fire & Rescue Services',
      number: '101',
      description: 'Firefighting & structural rescue assistance',
    ),
  ];
}
