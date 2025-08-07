import 'package:get/get.dart';

class GenderController extends GetxController {
  // Observable for selected gender
  var selectedGender = Rxn<String>();

  // Method to select gender (only one at a time)
  void selectGender(String gender) {
    if (selectedGender.value == gender) {
      // If already selected, deselect it
      selectedGender.value = null;
    } else {
      // Select the new gender
      selectedGender.value = gender;
    }
  }

  // Check if a specific gender is selected
  bool isSelected(String gender) {
    return selectedGender.value == gender;
  }

  // Get selected gender
  String? getSelectedGender() {
    return selectedGender.value;
  }

  // Reset selection
  void resetSelection() {
    selectedGender.value = null;
  }

  // Navigate after sign in is complete
  void navigateToSelectedGenderPage() {
    if (selectedGender.value != null) {
      switch (selectedGender.value!.toLowerCase()) {
        case 'رجل':
        case 'male':
          // Get.toNamed('/men');
          break;
        case 'إمراة':
        case 'female':
          // Get.toNamed('/women');
          break;
        default:
          Get.snackbar(
            'Error',
            'No valid gender selected',
            snackPosition: SnackPosition.BOTTOM,
          );
      }
    } else {
      Get.snackbar(
        'Selection Required',
        'Please select a gender first',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Check if gender is selected (for form validation)
  bool hasSelection() {
    return selectedGender.value != null;
  }
}
