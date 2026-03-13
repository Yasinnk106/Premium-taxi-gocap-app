import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppFlowStage { login, home, rideSelection, driverAssigned, tracking }

final appFlowControllerProvider =
    StateNotifierProvider<AppFlowController, AppFlowStage>((ref) {
      return AppFlowController();
    });

class AppFlowController extends StateNotifier<AppFlowStage> {
  AppFlowController() : super(AppFlowStage.login);

  void goToLogin() => state = AppFlowStage.login;

  void goToHome() => state = AppFlowStage.home;

  void goToRideSelection() => state = AppFlowStage.rideSelection;

  void goToDriverAssigned() => state = AppFlowStage.driverAssigned;

  void goToTracking() => state = AppFlowStage.tracking;
}
