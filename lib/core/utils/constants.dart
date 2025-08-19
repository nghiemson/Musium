enum AvatarSize {
  SUPPER,
  BIG,
  MEDIUM,
  SMALL,
  CUSTOM,
}

class KeysSecure {
  static const String TOKEN = 'TOKEN';
  static const String REFRESH_TOKEN = 'REFRESH_TOKEN';
  static const String CURRENT_USER = 'CURRENT_USER';
  static const String BOX_USERNAME = 'BOX_USERNAME';
  static const String EXPIRED_TIME = 'EXPIRED_TIME';
}

class ErrorCode {
  static const int SERVER_ERROR = 500;
  static const int NOT_FOUND = 404;
  static const int TOKEN_EXPIRE = 401;
}

class LocalStorageKey {
  static const String USER_INFO_DATA = 'USER_INFO';
  static const String DEVICE_INFO = 'DEVICE_INFO';
  static const String FIRST_INSTALL = 'FIRST_INSTALL';
}

mixin Constants {
  // TODO: set for debug
  // static const baseUrl = 'https://sandbox-apim.vn/rss/1.0';
  // TODO: set for release
  static const baseUrl = 'http://165.22.184.76:5001/';


}