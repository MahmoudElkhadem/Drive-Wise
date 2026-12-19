
import 'package:cars/core/utils/app_color.dart';
import 'package:cars/core/utils/app_route.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/cubit/inspection_state.dart';
import 'package:cars/features/inspection/model/car_inspection_model.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/ui/chassis_inspection.dart';
import 'package:cars/features/inspection/ui/documents_check.dart';
import 'package:cars/features/inspection/ui/engine_mechanical.dart';
import 'package:cars/features/inspection/ui/exterior_inspection.dart';
import 'package:cars/features/inspection/ui/interior_inspection.dart';
import 'package:cars/l10n/app_localizations.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class InspectionScreen extends StatefulWidget {
  const InspectionScreen({super.key});

  @override
  State<InspectionScreen> createState() => _InspectionScreenState();
}

class _InspectionScreenState extends State<InspectionScreen> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    context.read<InspectionCubit>().startNewInspection();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Convert the selected string into an enum.
  InspectionCondition? _parseCondition(String? value) {
    if (value == null) return null;

    switch (value.toLowerCase()) {
      case 'good':
        return InspectionCondition.good;
      case 'fair':
        return InspectionCondition.fair;
      case 'poor':
        return InspectionCondition.poor;
      default:
        return null;
    }
  }

  // Convert the enum back to the string expected by the UI widgets.
  String? _conditionLabel(InspectionCondition? condition) {
    if (condition == null) return null;

    switch (condition) {
      case InspectionCondition.good:
        return 'Good';
      case InspectionCondition.fair:
        return 'Fair';
      case InspectionCondition.poor:
        return 'Poor';
    }
  }

  void _updateCondition(InspectionPart part, String value) {
    final condition = _parseCondition(value);

    if (condition == null) return;

    context.read<InspectionCubit>().updateCondition(
      part: part,
      condition: condition,
    );
  }

  List<Widget> _buildInspectionPages(CarInspectionModel inspection) {

    final exterior = inspection.getSection(InspectionSection.exterior);
    final interior = inspection.getSection(InspectionSection.interior);
    final engine = inspection.getSection(InspectionSection.engineMechanical);
    final chassis = inspection.getSection(InspectionSection.chassis);
    final documents = inspection.getSection(InspectionSection.documents);

    return [
      ExteriorInspection(
        imagePath: exterior.imagePath,
        bodyPanels: _conditionLabel(
          exterior.partsConditions[InspectionPart.bodyPanels],
        ),
        paintCondition: _conditionLabel(
          exterior.partsConditions[InspectionPart.paintCondition],
        ),
        glassLights: _conditionLabel(
          exterior.partsConditions[InspectionPart.glassLights],
        ),
        tiresWheels: _conditionLabel(
          exterior.partsConditions[InspectionPart.tiresWheels],
        ),
        onBodyPanelsChanged: (value) =>
            _updateCondition(InspectionPart.bodyPanels, value),
        onPaintConditionChanged: (value) =>
            _updateCondition(InspectionPart.paintCondition, value),
        onGlassLightsChanged: (value) =>
            _updateCondition(InspectionPart.glassLights, value),
        onTiresWheelsChanged: (value) =>
            _updateCondition(InspectionPart.tiresWheels, value),
      ),

      InteriorInspection(
        imagePath: interior.imagePath,
        seatsUpholstery: _conditionLabel(
          interior.partsConditions[InspectionPart.seatsUpholstery],
        ),
        dashboardControls: _conditionLabel(
          interior.partsConditions[InspectionPart.dashboardControls],
        ),
        airConditioning: _conditionLabel(
          interior.partsConditions[InspectionPart.airConditioning],
        ),
        windowsElectronics: _conditionLabel(
          interior.partsConditions[InspectionPart.windowsElectronics],
        ),
        onSeatsUpholstery: (value) =>
            _updateCondition(InspectionPart.seatsUpholstery, value),
        onDashboardControls: (value) =>
            _updateCondition(InspectionPart.dashboardControls, value),
        onAirConditioning: (value) =>
            _updateCondition(InspectionPart.airConditioning, value),
        onWindowsElectronics: (value) =>
            _updateCondition(InspectionPart.windowsElectronics, value),
      ),

      EngineMechanical(
        imagePath: engine.imagePath,
        engineCondition: _conditionLabel(
          engine.partsConditions[InspectionPart.engineCondition],
        ),
        transmission: _conditionLabel(
          engine.partsConditions[InspectionPart.transmission],
        ),
        cooling: _conditionLabel(
          engine.partsConditions[InspectionPart.coolingFluids],
        ),
        brakes: _conditionLabel(
          engine.partsConditions[InspectionPart.brakesSuspension],
        ),
        onEngineCondition: (value) =>
            _updateCondition(InspectionPart.engineCondition, value),
        onTransmission: (value) =>
            _updateCondition(InspectionPart.transmission, value),
        onCooling: (value) =>
            _updateCondition(InspectionPart.coolingFluids, value),
        onBrakes: (value) =>
            _updateCondition(InspectionPart.brakesSuspension, value),
      ),

      ChassisInspection(
        imagePath: chassis.imagePath,
        chassisRails: _conditionLabel(
          chassis.partsConditions[InspectionPart.chassisRails],
        ),
        pillarsStructure: _conditionLabel(
          chassis.partsConditions[InspectionPart.pillarsStructure],
        ),
        underbody: _conditionLabel(
          chassis.partsConditions[InspectionPart.underbody],
        ),
        accidentRepairSigns: _conditionLabel(
          chassis.partsConditions[InspectionPart.accidentRepairSigns],
        ),
        onChassisRails: (value) =>
            _updateCondition(InspectionPart.chassisRails, value),
        onPillarsStructure: (value) =>
            _updateCondition(InspectionPart.pillarsStructure, value),
        onUnderbody: (value) =>
            _updateCondition(InspectionPart.underbody, value),
        onAccidentRepairSigns: (value) =>
            _updateCondition(InspectionPart.accidentRepairSigns, value),
      ),

      DocumentsCheck(
        imagePath: documents.imagePath,
        registrationLicense: _conditionLabel(
          documents.partsConditions[InspectionPart.registrationLicense],
        ),
        vinChassisNumber: _conditionLabel(
          documents.partsConditions[InspectionPart.vinChassisNumber],
        ),
        engineNumber: _conditionLabel(
          documents.partsConditions[InspectionPart.engineNumber],
        ),
        ownership: _conditionLabel(
          documents.partsConditions[InspectionPart.ownershipLegalStatus],
        ),
        onRegistrationLicense: (value) =>
            _updateCondition(InspectionPart.registrationLicense, value),
        onVinChassisNumber: (value) =>
            _updateCondition(InspectionPart.vinChassisNumber, value),
        onEngineNumber: (value) =>
            _updateCondition(InspectionPart.engineNumber, value),
        onOwnership: (value) =>
            _updateCondition(InspectionPart.ownershipLegalStatus, value),
      ),
    ];
  }

  Future<void> _saveInspection() async {
    final cubit = context.read<InspectionCubit>();

    await cubit.saveInspection();

    if (!mounted) return;

    if (cubit.state.status == InspectionStatus.saved) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoute.homeScreen,
            (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            cubit.state.errorMessage ?? 'Please complete the inspection.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<InspectionCubit, InspectionState>(
          builder: (context, state) {
            if (state.status == InspectionStatus.initial ||
                state.status == InspectionStatus.loading ||
                state.inspection == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final inspection = state.inspection!;
            final inspectionLists = _buildInspectionPages(inspection);

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  SizedBox(
                    height: 50.h,
                    width: double.infinity,
                    child: Row(
                      spacing: 10.w,
                      children: [
                        Text(
                          '${(inspection.progress * 100).round()}%',
                        ),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: inspection.progress,
                            backgroundColor: AppColor.darkGrey,
                            valueColor: AlwaysStoppedAnimation(
                              AppColor.lightGreen,
                            ),
                            minHeight: 8.h,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SmoothPageIndicator(
                    controller: _pageController,
                    count: inspectionLists.length,
                    effect: ExpandingDotsEffect(
                      dotColor: AppColor.lightGrey,
                      activeDotColor: AppColor.lightGreen,
                      dotHeight: 10,
                      dotWidth: 12,
                      expansionFactor: 2,
                    ),
                    onDotClicked: (index) {
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),

                  SizedBox(height: 10.h),

                  Expanded(
                    child: PageView.builder(
                      itemCount: inspectionLists.length,
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() {
                          currentPage = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return inspectionLists[index];
                      },
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: () {
                            if (currentPage > 0) {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.lightGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.of(context)!.back,
                            style: TextStyle(
                              color: AppColor.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: state.status == InspectionStatus.saving
                              ? null
                              : () {
                            if (currentPage < inspectionLists.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              _saveInspection();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.lightGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: state.status == InspectionStatus.saving
                              ? const CircularProgressIndicator()
                              : Text(
                            currentPage < inspectionLists.length - 1
                                ? AppLocalizations.of(context)!.next
                                : AppLocalizations.of(context)!.save,
                            style: TextStyle(
                              color: AppColor.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
