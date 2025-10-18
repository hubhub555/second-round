import 'package:flutter/material.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<int> _initialClose = [3, 3, 3, 3, 3];
  List<int> get initialClose => _initialClose;
  set initialClose(List<int> value) {
    _initialClose = value;
  }

  void addToInitialClose(int value) {
    initialClose.add(value);
  }

  void removeFromInitialClose(int value) {
    initialClose.remove(value);
  }

  void removeAtIndexFromInitialClose(int index) {
    initialClose.removeAt(index);
  }

  void updateInitialCloseAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    initialClose[index] = updateFn(_initialClose[index]);
  }

  void insertAtIndexInInitialClose(int index, int value) {
    initialClose.insert(index, value);
  }

  List<int> _initialTimestamp = [1, 2, 3, 4, 5];
  List<int> get initialTimestamp => _initialTimestamp;
  set initialTimestamp(List<int> value) {
    _initialTimestamp = value;
  }

  void addToInitialTimestamp(int value) {
    initialTimestamp.add(value);
  }

  void removeFromInitialTimestamp(int value) {
    initialTimestamp.remove(value);
  }

  void removeAtIndexFromInitialTimestamp(int index) {
    initialTimestamp.removeAt(index);
  }

  void updateInitialTimestampAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    initialTimestamp[index] = updateFn(_initialTimestamp[index]);
  }

  void insertAtIndexInInitialTimestamp(int index, int value) {
    initialTimestamp.insert(index, value);
  }
}
