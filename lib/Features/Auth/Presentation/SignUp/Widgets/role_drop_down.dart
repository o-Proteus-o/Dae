import 'package:dae/Core/Controllers/user_role.controller.dart';
import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:dae/Features/Users_role_men/Data/Model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoleDropdown extends StatelessWidget {
  final UserSelectionController controller;

  const RoleDropdown({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(18),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            borderRadius: BorderRadius.circular(18),
            isExpanded: true,
            hint: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text('Select your role', style: AppTextStyle.mediumText),
            ),
            value: controller.selectedRole.value?.id,
            onChanged: (String? roleId) {
              final role = controller.availableRoles.firstWhereOrNull(
                (r) => r.id == roleId,
              );
              controller.selectRole(role);
            },
            items: controller.availableRoles.map((UserRole role) {
              return DropdownMenuItem<String>(
                value: role.id,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Icon(role.icon, size: 20, color: AppColors.primaryColor),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(role.name, style: AppTextStyle.mediumText),
                            Text(
                              role.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (role.requiresDocuments)
                        Icon(Icons.upload_file, size: 16, color: Colors.orange),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
