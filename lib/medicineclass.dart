import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'medicineclass.g.dart';

@HiveType(typeId: 0)
class Medicine {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String dose;

  @HiveField(2)
  final int hour;

  @HiveField(3)
  final int minute;

  Medicine({
    required this.name,
    required this.dose,
    required this.hour,
    required this.minute,
  });

  TimeOfDay get time => TimeOfDay(hour: hour, minute: minute);
}
