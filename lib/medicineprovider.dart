import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'medicineclass.dart';

class MedicineProvider extends ChangeNotifier {
  final Box<Medicine> _box = Hive.box<Medicine>('medicines');
  List<Medicine> _medicines = [];

  List<Medicine> get medicines => _medicines;

  void addMedicine(Medicine m) {
    _medicines.add(m);
    notifyListeners();
  }

  void removeMedicine(int index) {
    _medicines.removeAt(index);
    notifyListeners();
  }

  void clearAll() {
    _medicines.clear();
    notifyListeners();
  }
}
