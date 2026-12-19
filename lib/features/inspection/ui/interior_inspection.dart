import 'package:cars/core/widgets/add_photo.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/ui/widgets/condition_selector.dart';
import 'package:cars/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class InteriorInspection extends StatefulWidget {
  const InteriorInspection({
    super.key,
    required this.seatsUpholstery,
    required this.dashboardControls,
    required this.airConditioning,
    required this.windowsElectronics,
    required this.onSeatsUpholstery,
    required this.onDashboardControls,
    required this.onAirConditioning,
    required this.onWindowsElectronics,
    required this.imagePath,
  });

  final String? seatsUpholstery;
  final String? dashboardControls;
  final String? airConditioning;
  final String? windowsElectronics;
  final String? imagePath;

  final Function(String) onSeatsUpholstery;
  final Function(String) onDashboardControls;
  final Function(String) onAirConditioning;
  final Function(String) onWindowsElectronics;

  @override
  State<InteriorInspection> createState() =>
      _InteriorInspectionState();
}


class _InteriorInspectionState extends State<InteriorInspection> {


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          spacing: 20.h,
          children: [
            DoubleText(
              largeText: AppLocalizations.of(context)!.interiorInspection,
              smallText: AppLocalizations.of(context)!.checkTheCabin,
            ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.seatsUpholstery,
            subtitle: AppLocalizations.of(context)!.checkWearTearsStains,
            selectedCondition: widget.seatsUpholstery,
            onSelected: widget.onSeatsUpholstery
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.dashBoardControls,
            subtitle: AppLocalizations.of(context)!.inspectWarningLights,
            selectedCondition: widget.dashboardControls,
            onSelected: widget.onDashboardControls
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.airConditioning,
            subtitle: AppLocalizations.of(context)!.testCoolingFanSpeeds,
            selectedCondition: widget.airConditioning,
            onSelected: widget.onAirConditioning
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.windowsElectronics,
            subtitle: AppLocalizations.of(context)!.checkWindowsLocks,
            selectedCondition: widget.windowsElectronics,
            onSelected: widget.onWindowsElectronics
          ),
            AddPhoto(
              imagePath: widget.imagePath,
              onImageSelected: (path) {
                context.read<InspectionCubit>().updateSectionImage(
                  section: InspectionSection.interior,
                  imagePath: path,
                );
              },
            ),
          ],
        ),
      );
  }
}


