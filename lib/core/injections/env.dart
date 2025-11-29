enum Environment {
  development,
  production,
  staging,
  testing,
  unknown,
}

extension EnvironmentExtension on Environment {
  String get value {
    switch (this) {
      case Environment.development:
        return 'development';
      case Environment.production:
        return 'production';
      case Environment.staging:
        return 'staging';
      case Environment.testing:
        return 'testing';
      default:
        return 'development';
    }
  }

  String get baseURL {
    switch (this) {
      case Environment.development:
        return 'stagingpeta.dpi.co.id';
      case Environment.production:
        return '';
      case Environment.staging:
        return '';
      case Environment.testing:
        return '';
      default:
        return 'http://localhost:3000';
    }
  }

  bool get isDevelopMode {
    switch (this) {
      case Environment.development:
        return true;
      case Environment.production:
        return false;
      case Environment.staging:
        return false;
      case Environment.testing:
        return true;
      default:
        return true;
    }
  }
}
