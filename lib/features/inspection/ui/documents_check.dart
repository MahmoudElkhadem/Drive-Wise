import 'package:cars/core/widgets/add_photo.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:cars/features/inspection/cubit/inspection_cubit.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/ui/widgets/condition_selector.dart';
import 'package:cars/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class DocumentsCheck extends StatefulWidget {
  const DocumentsCheck({
    super.key,
    required this.registrationLicense,
    required this.vinChassisNumber,
    required this.engineNumber,
    required this.ownership,
    required this.onRegistrationLicense,
    required this.onVinChassisNumber,
    required this.onEngineNumber,
    required this.onOwnership,
    required this.imagePath
  });

  final String? registrationLicense;
  final String? vinChassisNumber;
  final String? engineNumber;
  final String? ownership;
  final String? imagePath;

  final Function(String) onRegistrationLicense;
  final Function(String) onVinChassisNumber;
  final Function(String) onEngineNumber;
  final Function(String) onOwnership;

  @override
  State<DocumentsCheck> createState() =>
      _DocumentsCheckState();
}

class _DocumentsCheckState extends State<DocumentsCheck> {


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          spacing: 20.h,
          children: [
            DoubleText(
              largeText: AppLocalizations.of(context)!.documentsCheck,
              smallText: AppLocalizations.of(context)!.licenseVIN,
            ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.registrationLicense,
            subtitle: AppLocalizations.of(context)!.checkValidity,
            selectedCondition: widget.registrationLicense,
            onSelected: widget.onRegistrationLicense
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.vinChassisNumber,
            subtitle: AppLocalizations.of(context)!.matchTheNumberWithOfficialDocuments,
            selectedCondition: widget.vinChassisNumber,
            onSelected: widget.onVinChassisNumber
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.engineNumber,
            subtitle: AppLocalizations.of(context)!.verifyTheEngineNumber,
            selectedCondition: widget.engineNumber,
            onSelected: widget.onEngineNumber
          ),

          ConditionSelector(
            title: AppLocalizations.of(context)!.ownership,
            subtitle: AppLocalizations.of(context)!.reviewOwnership,
            selectedCondition: widget.ownership,
            onSelected: widget.onOwnership
          ),

            AddPhoto(
              imagePath: widget.imagePath,
              onImageSelected: (path) {
                context.read<InspectionCubit>().updateSectionImage(
                  section: InspectionSection.documents,
                  imagePath: path,
                );
              },
            ),
          ],
        ),
      );
  }
}


