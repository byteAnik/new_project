// ignore_for_file: constant_identifier_names
String? url = 'https://afreed.softvencefsd.xyz/api';

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class Endpoints {
  Endpoints._();
  //backend_url
  // App Url

  static String register() => "/register";
  static String logIn() => "/api/login";
  static String verifyEmail() => "/verify/registration";
  static String login() => "/login";
  static String profile() => "/profile";
  static String patientStatistics() => "/patient-stats";
  static String logout() => "/logout";
  static String profileEdit() => "/profile/update";
  static String updateAvater() => "/profile/update-avatar";
  static String pasaUpdate() => "/update-password";
  static String sendOtp() => "/forgot-password";
  static String forgetOtp() => "/verify-otp";
  static String forgetChange() => "/reset-password";
  static String patientInfo() => "/patient-information";
  static String patientDetails(int page) => "/patient-information?page=$page";
  static String patientUpdate(int id) => "/patient-information/$id";
  static String deleteSingle(int id) => "/patient-information/$id";
  static String status(int id) => "/patient-information/tasks/toggle/$id";
  static String postCustom() => "/custom-tasks/store";
  static String getCustom() => "/custom-tasks";


  // Customer API Url
}
