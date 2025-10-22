
class BiometricService {
  final bool demoMode;

  BiometricService({this.demoMode = true});
  Future<bool> authenticate() async {
    if (demoMode) return true;
 
    return false;
  }
}
