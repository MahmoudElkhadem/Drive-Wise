
import 'dart:io';

import 'package:cars/core/utils/app_color.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class AddPhoto extends StatelessWidget {
  final String? imagePath;
  final ValueChanged<String> onImageSelected;

  const AddPhoto({
    super.key,
    this.imagePath,
    required this.onImageSelected,
  });

  Future<void> _pickImage(
      BuildContext context,
      ImageSource source,
      ) async {
    try {
      final picker = ImagePicker();

      final XFile? pickedImage = await picker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (pickedImage == null || !context.mounted) return;

      final savedPath = await saveImagePermanently(pickedImage);

      if (savedPath != null && context.mounted) {
        onImageSelected(savedPath);
      }
    } catch (e) {
      debugPrint('Image Picker Error: $e');
    }
  }

  Future<String?> saveImagePermanently(
      XFile pickedImage,
      ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();

      final imagesDirectory = Directory(
        path.join(directory.path, 'inspection_images'),
      );

      if (!await imagesDirectory.exists()) {
        await imagesDirectory.create(recursive: true);
      }

      final extension = path.extension(pickedImage.path);

      final fileName =
          '${DateTime.now().microsecondsSinceEpoch}$extension';

      final savedImage = await File(pickedImage.path).copy(
        path.join(imagesDirectory.path, fileName),
      );

      return savedImage.path;
    } catch (e) {
      debugPrint('Save Image Error: $e');
      return null;
    }
  }

  void _showPickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.darkGrey,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: AppColor.lightGreen,
                ),
                title: const Text(
                  'Choose from Gallery',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(context, ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.camera_alt,
                  color: AppColor.lightGreen,
                ),
                title: const Text(
                  'Take a Photo',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(context, ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showPickerOptions(context),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: EdgeInsets.all(10.dg),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColor.darkGrey,
        ),
        child: Row(
          spacing: 15.w,
          children: [
            if (imagePath != null && imagePath!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  File(imagePath!),
                  width: 65.w,
                  height: 65.h,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) {
                    return const Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white54,
                    );
                  },
                ),
              )
            else
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColor.darkGreen,
                ),
                padding: EdgeInsets.all(8.dg),
                child: const Icon(
                  Icons.add,
                  color: AppColor.lightGreen,
                ),
              ),
            Expanded(
              child: DoubleText(
                largeText: imagePath == null
                    ? 'Add Photos'
                    : 'Change Photo',
                smallText: imagePath == null
                    ? 'Capture any damage you find'
                    : 'Tap to choose another photo',
                largeTextSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
