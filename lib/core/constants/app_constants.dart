class AppConstants {
  AppConstants._(); // Constructeur privé : empêche l'instanciation
  

  // Informations générales de l'app
  static const String appName = "LecturaApp";
  static const String appVersion = "1.0.0";



/* -----------------------------------------------------------------*/

  // Configuration Database (SQFlite)
  static const String dbName = "lectura_database.db";
  static const int dbVersion = 1;

  /// Noms des tables 
  static const String tableUsers = "users";
  static const String tableBooks = "books";
  static const String tableNotes = "notes";


/* --------------------------------------------------------------------- */

// Configuration de la Navigation premier niveau
static const String onboardingRoute = "/onboarding";
static const String registerRoute = "/register";
static const String homeRoute = "/home";

// Configuration de la Navigation second niveau
static const String homeScreenRoute = "/homescreen";
static const String onReadRoute = "/onreadscreen";
static const String readRoute = "/readscreen";
static const String profileRoute = "/profilescreen";
}