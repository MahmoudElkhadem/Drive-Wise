import 'package:cars/core/widgets/add_photo.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/ui/widgets/condition_selector.dart';
import 'package:cars/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class EngineMechanical extends StatefulWidget {
  const EngineMechanical({
    super.key,
    required this.engineCondition,
    required this.transmission,
    required this.cooling,
    required this.brakes,
    required this.onEngineCondition,
    required this.onTransmission,
    required this.onCooling,
    required this.onBrakes,
    required this.imagePath
  });

  final String? engineCondition;
  final String? transmission;
  final String? cooling;
  final String? brakes;
  final String? imagePath;

  final Function(String) onEngineCondition;
  final Function(String) onTransmission;
  final Function(String) onCooling;
  final Function(String) onBrakes;

  @override
  State<EngineMechanical> createState() =>
      _EngineMechanicalState();
}

class _EngineMechanicalState extends State<EngineMechanical> {


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          spacing: 20.h,
          children: [
            DoubleText(
              largeText: AppLocalizations.of(context)!.engineMechanical,
              smallText: AppLocalizations.of(context)!.engineTransmission,
            ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.engineCondition,
            subtitle: AppLocalizations.of(context)!.checkWearTearsStains,
            selectedCondition: widget.engineCondition,
            onSelected: widget.onEngineCondition
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.transmission,
            subtitle: AppLocalizations.of(context)!.checkGearShifts,
            selectedCondition: widget.transmission,
            onSelected: widget.onTransmission
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.coolingFluids,
            subtitle: AppLocalizations.of(context)!.inspectCoolant,
            selectedCondition: widget.cooling,
            onSelected: widget.onCooling
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.brakesSuspension,
            subtitle: AppLocalizations.of(context)!.checkBrakingResponse,
            selectedCondition: widget.brakes,
            onSelected: widget.onBrakes
          ),
            AddPhoto(
              imagePath: widget.imagePath,
              onImageSelected: (path) {
                context.read<InspectionCubit>().updateSectionImage(
                  section: InspectionSection.engineMechanical,
                  imagePath: path,
                );
              },
            ),
          ],
        ),
      );
  }
}


