import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:softair_assignment/blocs/home_event.dart';
import 'package:softair_assignment/blocs/home_state.dart';
import 'package:softair_assignment/models/medicine_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  List<MedicineModel> medicineList = [];
  TextEditingController controller = TextEditingController();

  HomeBloc() : super(InitState()) {
    on<InitEvent>((event, emit) async {
      await _initEventHandler(event, emit);
    });
    on<DecreamentMedicineCounterEvent>((event, emit) async {
      await _decreamentCounter(event, emit);
    });
    on<AddMedicineEvent>((event, emit) async {
      await _addMedicine(event, emit);
    });
  }

  Future<void> _initEventHandler(
    InitEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(LoadingState());
    await Future.delayed(Duration(seconds: 1)); // added duration for user experience
    medicineList.add(MedicineModel(medicineName: "Paracetamol", count: 1));
    medicineList.add(MedicineModel(medicineName: "Ibuprofen", count: 1));
    medicineList.add(MedicineModel(medicineName: "Amoxicillin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Cetirizine", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    medicineList.add(MedicineModel(medicineName: "Metformin", count: 1));
    emit(UpdateUIState());
  }

  Future<void> _decreamentCounter(
    DecreamentMedicineCounterEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (medicineList[event.index].count > 1) {
      medicineList[event.index].count--;
      emit(UpdateUIState());
    } else {
      emit(ShowConfirmationPopUpState(event.index));
    }
  }

  Future<void> _addMedicine(
    AddMedicineEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(LoadingState());
    await Future.delayed(Duration(seconds: 1)); // added duration for user experience
    try {
      if (controller.text.isNotEmpty) {
        medicineList.add(
          MedicineModel(medicineName: controller.text, count: 1),
        );
        controller.text = "";
      }
    } catch (e) {
      log("Error while adding medicine: ${e.toString()}");
    }
    emit(UpdateUIState());
  }
}
