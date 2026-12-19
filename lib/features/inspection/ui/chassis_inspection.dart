import 'package:cars/core/widgets/add_photo.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/ui/widgets/condition_selector.dart';
import 'package:cars/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class ChassisInspection extends StatefulWidget {
  const ChassisInspection({
    super.key,
    required this.chassisRails,
    required this.pillarsStructure,
    required this.underbody,
    required this.accidentRepairSigns,
    required this.onChassisRails,
    required this.onPillarsStructure,
    required this.onUnderbody,
    required this.onAccidentRepairSigns,
    required this.imagePath
  });

  final String? chassisRails;
  final String? pillarsStructure;
  final String? underbody;
  final String? accidentRepairSigns;
  final String? imagePath;

  final Function(String) onChassisRails;
  final Function(String) onPillarsStructure;
  final Function(String) onUnderbody;
  final Function(String) onAccidentRepairSigns;

  @override
  State<ChassisInspection> createState() =>
      _ChassisInspectionState();
}

class _ChassisInspectionState extends State<ChassisInspection> {


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          spacing: 20.h,
          children: [
            DoubleText(
              largeText: AppLocalizations.of(context)!.chassisInspection,
              smallText: AppLocalizations.of(context)!.chassisPillarsUnderbody,
            ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.chassisRails,
            subtitle: AppLocalizations.of(context)!.lookForBendsCracks,
            selectedCondition: widget.chassisRails,
            onSelected: widget.onChassisRails
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.pillarsStructure,
            subtitle: AppLocalizations.of(context)!.inspectA,
            selectedCondition: widget.pillarsStructure,
            onSelected: widget.onPillarsStructure
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.underbody,
            subtitle: AppLocalizations.of(context)!.checkFloorPanels,
            selectedCondition: widget.underbody,
            onSelected: widget.onUnderbody
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.accidentRepairSigns,
            subtitle: AppLocalizations.of(context)!.lookForUnevenSeams,
            selectedCondition: widget.accidentRepairSigns,
            onSelected: widget.onAccidentRepairSigns
          ),
            AddPhoto(
              imagePath: widget.imagePath,
              onImageSelected: (path) {
                context.read<InspectionCubit>().updateSectionImage(
                  section: InspectionSection.chassis,
                  imagePath: path,
                );
              },
            ),
          ],
        ),
      );
  }
}


