import 'package:get/get.dart';
import 'package:muli_project_managmenet/core/getStorage/get_storage.dart';
import 'package:muli_project_managmenet/ui/main/home/model/student_model.dart';

class StudentDetailsController extends GetxController {
  final StudentModel student = Get.arguments;
  Map<String, dynamic>? data;

  late RxString canWrite;
  late RxString canRead;
  late RxString canStudy;
  late RxBool speechTherapy;
  late RxBool physicalTherapy;
  late RxBool occupationalTherapy;

  late Map<String, dynamic>? studentEvaluation = {};

  @override
  void onInit() async {
    checkStudentEvaluation();
    super.onInit();
  }

  void checkStudentEvaluation() async {
    data = await MyGetStorage.getStorageStudentEvaluation();
    if (data != null) {
      if (data!.containsKey(student.guradianId)) {
        List studentData = data![student.guradianId] ?? [];

        canWrite = convertFromStringToRxString(studentData[0]);
        canRead = convertFromStringToRxString(studentData[1]);
        canStudy = convertFromStringToRxString(studentData[2]);
        speechTherapy = convertFromBoolToRxBool(studentData[3]);
        physicalTherapy = convertFromBoolToRxBool(studentData[4]);
        occupationalTherapy = convertFromBoolToRxBool(studentData[5]);
      } else {
        canRead = "".obs;
        canWrite = "".obs;
        canStudy = "".obs;
        speechTherapy = false.obs;
        physicalTherapy = false.obs;
        occupationalTherapy = false.obs;
      }
    } else {
      canRead = "".obs;
      canWrite = "".obs;
      canStudy = "".obs;
      speechTherapy = false.obs;
      physicalTherapy = false.obs;
      occupationalTherapy = false.obs;
    }
  }

  Future<void> saveStudentEvaluation() async {
    if (data != null) {
      studentEvaluation = data;
      if (data!.containsKey(student.guradianId)) {
        studentEvaluation!.update(student.guradianId, (newValue) {
          newValue = [
            canWrite.value,
            canRead.value,
            canStudy.value,
            speechTherapy.value,
            physicalTherapy.value,
            occupationalTherapy.value,
          ];
          return newValue;
        });
      } else {
        studentEvaluation!.addAll({
          student.guradianId: [
            canWrite.value,
            canRead.value,
            canStudy.value,
            speechTherapy.value,
            physicalTherapy.value,
            occupationalTherapy.value,
          ],
        });
      }
    } else {
      // studentEvaluation![student.guradianId] = [
      //   canWrite.value,
      //   canRead.value,
      //   canStudy.value,
      // ];
      studentEvaluation!.addAll({
        student.guradianId: [
          canWrite.value,
          canRead.value,
          canStudy.value,
          speechTherapy.value,
          physicalTherapy.value,
          occupationalTherapy.value,
        ],
      });
    }
    print(studentEvaluation);

    MyGetStorage.saveStorageStudentEvaluation(studentEvaluation!);
  }

  RxString convertFromStringToRxString(String state) {
    return state.obs;
  }

  RxBool convertFromBoolToRxBool(bool state) {
    return state.obs;
  }
}
