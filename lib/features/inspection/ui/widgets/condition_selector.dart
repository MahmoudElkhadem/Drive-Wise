import 'package:cars/core/utils/app_color.dart';
import 'package:cars/core/widgets/double_text.dart';
import 'package:flutter/material.dart';

class ConditionSelector extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? selectedCondition;
  final Function(String) onSelected;

  const ConditionSelector({
    super.key,
    required this.title,
    required this.selectedCondition,
    required this.onSelected,
    required this.subtitle,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColor.darkGrey
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DoubleText(
            largeText: title,
            smallText: subtitle,
            largeTextSize: 18,
          ),

          const SizedBox(height: 8),

          Row(
            children: ['Good', 'Fair', 'Poor'].map((condition) {
              final isSelected = selectedCondition == condition;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    selectedColor: AppColor.lightGreen,
                    label: Text(condition),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        onSelected(condition);
                      }
                    },
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
