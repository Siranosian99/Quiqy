class ServiceConsts {
  static final ServiceConsts _instance = ServiceConsts._internal();

  ServiceConsts._internal();

  factory ServiceConsts() {
    return _instance;
  }

  String baseUrl='https://opentdb.com/api.php';
}
