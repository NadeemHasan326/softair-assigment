import 'package:flutter/material.dart';

abstract class HomeEvent {}

class InitEvent extends HomeEvent {
  BuildContext context;
  InitEvent({required this.context});
}

class AddMedicineEvent extends HomeEvent {
  BuildContext context;
  AddMedicineEvent(this.context);
}

class DecreamentMedicineCounterEvent extends HomeEvent{
  int index;
  DecreamentMedicineCounterEvent(this.index);
}
