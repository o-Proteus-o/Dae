import 'package:dae/Core/Utils/Constant/app_color_style.dart';
import 'package:dae/Core/Utils/Constant/app_text_style.dart';
import 'package:dae/Features/User_role_women/Presentation/Student/female_student_screen.dart';
import 'package:dae/Features/Users_role_men/Data/Model/user_model.dart';
import 'package:dae/Features/Users_role_men/Presentation/Student/male_student_screen.dart';
import 'package:dae/Shared/Widgets/pending_approval_screen.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserSelectionController extends GetxController {
  // Observable for selected gender
  var selectedGender = Rxn<String>();

  // Observable for selected role
  var selectedRole = Rxn<UserRole>();

  // Observable for uploaded documents
  var uploadedDocuments = <PlatformFile>[].obs;

  // Observable for UI state
  var showDocumentUpload = false.obs;

  // Available user roles - now gender-aware
  List<UserRole> get availableRoles {
    final baseRoles = [
      UserRole(
        id: 'new_student',
        name: 'New Student',
        description: 'First time registering as a student',
        icon: Icons.school,
      ),
      UserRole(
        id: 'returning_student',
        name: 'Returning Student',
        description: 'Already enrolled student',
        icon: Icons.assignment_ind,
      ),
      UserRole(
        id: 'teacher',
        name: 'Teacher',
        description: 'Faculty member or instructor',
        icon: Icons.person_2,
        requiresDocuments: true,
      ),
      UserRole(
        id: 'admin',
        name: 'Administrator',
        description: 'Administrative staff',
        icon: Icons.admin_panel_settings,
        requiresDocuments: true,
      ),
      UserRole(
        id: 'parent',
        name: 'Parent/Guardian',
        description: 'Student\'s parent or guardian',
        icon: Icons.family_restroom,
      ),
    ];

    // Filter roles based on selected gender if needed
    // For now, returning all roles but you can add gender-specific filtering here
    return baseRoles;
  }

  void selectGender(String gender) {
    if (selectedGender.value == gender) {
      selectedGender.value = null;
    } else {
      selectedGender.value = gender;
    }

    // Reset role selection when gender changes to ensure consistency
    selectedRole.value = null;
    showDocumentUpload.value = false;
    uploadedDocuments.clear();
  }

  void selectRole(UserRole? role) {
    selectedRole.value = role;
    showDocumentUpload.value = role?.requiresDocuments ?? false;

    if (!(role?.requiresDocuments ?? false)) {
      uploadedDocuments.clear();
    }
  }

  bool isGenderSelected(String gender) {
    return selectedGender.value == gender;
  }

  String? getSelectedGender() => selectedGender.value;
  UserRole? getSelectedRole() => selectedRole.value;
  List<PlatformFile> getUploadedDocuments() => uploadedDocuments.toList();

  bool hasGenderSelection() => selectedGender.value != null;
  bool hasRoleSelection() => selectedRole.value != null;
  bool hasRequiredDocuments() {
    if (selectedRole.value?.requiresDocuments == true) {
      return uploadedDocuments.isNotEmpty;
    }
    return true;
  }

  bool isFormValid() {
    return hasGenderSelection() && hasRoleSelection() && hasRequiredDocuments();
  }

  Future<void> uploadDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'png'],
        allowMultiple: true,
      );

      if (result != null) {
        uploadedDocuments.addAll(result.files);
        Get.snackbar(
          'Success',
          '${result.files.length} document(s) uploaded',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green[800],
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to upload documents',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.red[800],
      );
    }
  }

  void removeDocument(int index) {
    if (index < uploadedDocuments.length) {
      uploadedDocuments.removeAt(index);
    }
  }

  Future<void> navigateBasedOnSelection(String name) async {
    if (!isFormValid()) {
      _showValidationError();
      return;
    }

    final role = selectedRole.value!;
    final gender = selectedGender.value!;

    if (role.requiresDocuments && uploadedDocuments.isNotEmpty) {
      await _handleDocumentApprovalFlow(role, gender, name);
    } else {
      await _handleImmediateNavigation(role, gender, name);
    }
  }

  // Enhanced navigation methods with gender-specific routing
  Future<void> _handleImmediateNavigation(
    UserRole role,
    String gender,
    String name,
  ) async {
    // Get.snackbar(
    //   'مرحباً بك!',
    //   'جاري توجيهك إلى صفحتك الرئيسية...',
    //   snackPosition: SnackPosition.BOTTOM,
    //   backgroundColor: AppColors.primaryColor.withOpacity(0.1),
    //   colorText: Colors.green[800],
    //   animationDuration: Duration(milliseconds: 500),
    //   duration: Duration(seconds: 2),
    // );

    await Future.delayed(Duration(milliseconds: 1000));

    switch (role.id) {
      case 'new_student':
        _navigateNewStudent(gender, name);
        break;
      case 'returning_student':
        _navigateReturningStudent(gender, name);
        break;
      case 'parent':
        _navigateParent(gender, name);
        break;
      default:
        _navigateDefault(name);
    }
  }

  // Gender-specific navigation methods
  void _navigateNewStudent(String gender, String name) {
    // Navigate to gender-specific student screens
    final g = gender.toLowerCase();
    if (g == 'male' || g == 'men' || g == 'رجل') {
      Get.to(
        () => MaleNewStudentScreen(),
        transition: Transition.cupertino,
        arguments: {
          'gender': gender,
          'name': name,
          'userType': 'new_student_male',
        },
      );
    } else if (g == 'female' || g == 'women' || g == 'إمرة') {
      Get.to(
        () => FemaleNewStudentScreen(),
        transition: Transition.cupertino,
        arguments: {
          'gender': gender,
          'name': name,
          'userType': 'new_student_female',
        },
      );
    } else {
      // Fallback to generic screen
      Get.to(
        () => MaleNewStudentScreen(),
        transition: Transition.cupertino,
        arguments: {
          'gender': gender,
          'name': name,
          'userType': 'new_student_generic',
        },
      );
    }
  }

  void _navigateReturningStudent(String gender, String name) {
    // Navigate to gender-specific returning student screens
    final g = gender.toLowerCase();
    if (g == 'male' || g == 'men' || g == 'رجل') {
      Get.offAllNamed(
        '/male-returning-student',
        arguments: {
          'gender': gender,
          'name': name,
          'userType': 'returning_student_male',
        },
      );
    } else if (g == 'female' || g == 'women' || g == 'إمرة') {
      Get.offAllNamed(
        '/female-returning-student',
        arguments: {
          'gender': gender,
          'name': name,
          'userType': 'returning_student_female',
        },
      );
    } else {
      Get.offAllNamed(
        '/returning-student',
        arguments: {
          'gender': gender,
          'name': name,
          'userType': 'returning_student_generic',
        },
      );
    }
  }

  void _navigateParent(String gender, String name) {
    // Parents might see content based on their child's gender
    Get.offAllNamed(
      '/parent-dashboard',
      arguments: {
        'parentGender': gender,
        'childGender':
            gender, // You might want to ask for child's gender separately
        'name': name,
        'userType': 'parent',
      },
    );
  }

  void _navigateDefault(String name) {
    Get.snackbar(
      "Hi",
      "You Made It - ${selectedGender.value} ${selectedRole.value?.name}",
    );
  }

  // Enhanced document approval flow with gender context
  Future<void> _handleDocumentApprovalFlow(
    UserRole role,
    String gender,
    String name,
  ) async {
    try {
      Get.snackbar(
        'جاري الإرسال...',
        'يتم إرسال مستنداتك للمراجعة',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.withOpacity(0.1),
        colorText: Colors.blue[800],
        duration: Duration(seconds: 2),
      );

      await _submitDocuments();
      await _showDocumentSubmissionDialog(role);

      // Navigate to gender-specific pending approval page
      String approvalRoute = _getGenderSpecificApprovalRoute(role.id, gender);

      Get.offAllNamed(
        approvalRoute,
        arguments: {
          'role': role.id,
          'roleName': role.name,
          'gender': gender,
          'name': name,
          'userType': '${role.id}_${gender.toLowerCase()}_pending',
        },
      );
    } catch (e) {
      Get.snackbar(
        'خطأ في الإرسال',
        'فشل في إرسال المستندات',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.red[800],
      );
    }
  }

  // Helper method to determine gender-specific approval routes
  String _getGenderSpecificApprovalRoute(String roleId, String gender) {
    final g = gender.toLowerCase();
    String genderPrefix = (g == 'male' || g == 'men' || g == 'رجل')
        ? 'male'
        : 'female';

    switch (roleId) {
      case 'teacher':
        return '/pending-approval-$genderPrefix-teacher';
      case 'admin':
        return '/pending-approval-$genderPrefix-admin';
      default:
        return '/pending-approval';
    }
  }

  // Show document submission success dialog
  Future<void> _showDocumentSubmissionDialog(UserRole role) async {
    return Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 28),
            SizedBox(width: 12),
            Text('تم الإرسال بنجاح!', style: AppTextStyle.bottonText),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'تم إرسال مستنداتك بنجاح إلى الإدارة للمراجعة.',
              style: AppTextStyle.usuallText,
            ),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.schedule, color: Colors.orange[700], size: 20),
                      SizedBox(width: 8),
                      Text(
                        'في انتظار الموافقة',
                        style: AppTextStyle.mediumText.copyWith(
                          color: Colors.orange[700],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'لا يمكنك الوصول إلى حسابك كـ${role.name} حتى تتم الموافقة على مستنداتك من قبل الإدارة.',
                    style: AppTextStyle.mediumSizeText.copyWith(
                      color: Colors.orange[600],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'ستتلقى إشعاراً عند الموافقة على طلبك.',
                    style: AppTextStyle.coloredText.copyWith(
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.to(() => PendingApprovalScreen());
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text('متابعة', style: AppTextStyle.bottonText),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  // Document submission simulation
  Future<void> _submitDocuments() async {
    await Future.delayed(Duration(seconds: 2));
    print(
      'Documents submitted successfully for approval - Gender: ${selectedGender.value}, Role: ${selectedRole.value?.name}',
    );
  }

  void _showValidationError() {
    String message = '';
    if (!hasGenderSelection()) {
      message = 'Please select your gender';
    } else if (!hasRoleSelection()) {
      message = 'Please select your role';
    } else if (!hasRequiredDocuments()) {
      message = 'Please upload required documents';
    }

    Get.snackbar(
      'Validation Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.red[800],
    );
  }

  // Reset all selections
  void resetAll() {
    selectedGender.value = null;
    selectedRole.value = null;
    uploadedDocuments.clear();
    showDocumentUpload.value = false;
  }

  // Helper method to get gender-appropriate content
  Map<String, dynamic> getGenderSpecificContent() {
    final gender = selectedGender.value?.toLowerCase();
    final role = selectedRole.value?.id;

    return {
      'showMaleContent': gender == 'male' || gender == 'men',
      'showFemaleContent': gender == 'female' || gender == 'women',
      'contentFilter': '${role}_$gender',
      'userType': '${role}_$gender',
    };
  }
}








// try {
    //   final dio = Dio();
    //   final formData = FormData();

    //   formData.fields
    //     ..add(MapEntry('role', selectedRole.value!.id.toString()))
    //     ..add(MapEntry('gender', selectedGender.value.toString()))
    //     ..add(
    //       MapEntry('to', 'idriseneina@gmail.com'),
    //     ); // Replace with your email

    //   for (var file in uploadedDocuments) {
    //     if (file.path != null) {
    //       formData.files.add(
    //         MapEntry(
    //           'attachments',
    //           await MultipartFile.fromFile(file.path!, filename: file.name),
    //         ),
    //       );
    //     }
    //   }

    //   final response = await dio.post(
    //     'https://your-server.com/send-email',
    //     data: formData,
    //     options: Options(contentType: 'multipart/form-data'),
    //   );

    //   if (response.statusCode == 200) {
    //     Get.snackbar(
    //       'Success',
    //       'Documents submitted and emailed!',
    //       snackPosition: SnackPosition.BOTTOM,
    //     );
    //   } else {
    //     Get.snackbar(
    //       'Error',
    //       'Failed to send email',
    //       snackPosition: SnackPosition.BOTTOM,
    //     );
    //   }
    // } catch (e) {
    //   print("Dio error: $e");
    //   Get.snackbar(
    //     'Error',
    //     'An error occurred during submission.',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    // }
    // Here you would make actual API call:
    // final response = await documentService.submitForApproval({
    //   'role': selectedRole.value!.id,
    //   'gender': selectedGender.value,
    //   'documents': uploadedDocuments.map((doc) => doc.path).toList(),
    // });