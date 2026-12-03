part of 'app_pages.dart';

abstract class Routes {
  static const LOGIN = _Paths.LOGIN;
  static const HOMESCREEN = _Paths.HOMESCREEN;
  static const TAKS = _Paths.TAKS;
  static const PROFILE = _Paths.PROFILE;
  static const FRIENDS = _Paths.FRIENDS;
}

abstract class _Paths {
  static const LOGIN = '/login';
  static const HOMESCREEN = '/homescreen';
  static const TAKS = '/taks';
  static const PROFILE = '/profile';
  static const FRIENDS = '/friends';
}
