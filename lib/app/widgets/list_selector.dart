import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';
import 'package:task/app/utils/app_style.dart';

import 'custom_ratio_button.dart';

class ListSelector extends StatelessWidget {
  final String title;
  final String subtitle;
  final RxList<String> items;
  final RxString selectedItem;
  final void Function(String) onSelected;

  const ListSelector({
    super.key,
    required this.title,
    required this.subtitle,
    required this.items,
    required this.selectedItem,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(title, style: AppStyles.largeTitle),
              const Gap(6),
              Text(subtitle, style: AppStyles.smallTitle),
              const Gap(20),
              Obx(()=> ListView.builder(
                itemCount: items.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  var item = items[index];
          
                  return Obx(()=> CustomRadioButton(
                    label: item,
          
                    isSelected: selectedItem.value == item,
                    onTap: () {
                      onSelected(item);
                      Get.back(); // Close after selection
                    },
                  ),);
                },
              ),),
            ],
          ),
        ),
    
    );
  }
}
