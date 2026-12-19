
enum InspectionSection {
  exterior,
  interior,
  engineMechanical,
  chassis,
  documents,
}

enum InspectionCondition {
  good,
  fair,
  poor;

  int get score {
    switch (this) {
      case InspectionCondition.good:
        return 100;
      case InspectionCondition.fair:
        return 50;
      case InspectionCondition.poor:
        return 0;
    }
  }

  static InspectionCondition? fromName(String? name) {
    for (final condition in values) {
      if (condition.name == name) return condition;
    }
    return null;
  }
}

enum InspectionPart {
  // Exterior
  bodyPanels(InspectionSection.exterior),
  paintCondition(InspectionSection.exterior),
  glassLights(InspectionSection.exterior),
  tiresWheels(InspectionSection.exterior),

  // Interior
  seatsUpholstery(InspectionSection.interior),
  dashboardControls(InspectionSection.interior),
  airConditioning(InspectionSection.interior),
  windowsElectronics(InspectionSection.interior),

  // Engine & Mechanical
  engineCondition(InspectionSection.engineMechanical),
  transmission(InspectionSection.engineMechanical),
  coolingFluids(InspectionSection.engineMechanical),
  brakesSuspension(InspectionSection.engineMechanical),

  // Chassis
  chassisRails(InspectionSection.chassis),
  pillarsStructure(InspectionSection.chassis),
  underbody(InspectionSection.chassis),
  accidentRepairSigns(InspectionSection.chassis),

  // Documents
  registrationLicense(InspectionSection.documents),
  vinChassisNumber(InspectionSection.documents),
  engineNumber(InspectionSection.documents),
  ownershipLegalStatus(InspectionSection.documents);

  const InspectionPart(this.section);

  final InspectionSection section;

  static InspectionPart? fromName(String? name) {
    for (final part in values) {
      if (part.name == name) return part;
    }
    return null;
  }
}
