// Minimal biometric helper used only to abstract calls.
// Kept intentionally tiny: in demo mode `authenticate()` returns true
// to avoid needing device setup. Replace with LocalAuthentication logic
// when you want real biometric checks.

class BiometricService {
  final bool demoMode;

  BiometricService({this.demoMode = true});

  // In demo mode we just return true so flows continue during testing.
  Future<bool> authenticate() async {
    if (demoMode) return true;
    // TODO: implement LocalAuthentication flow for real devices
    return false;
  }
}
