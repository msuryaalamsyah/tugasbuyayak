import 'dart:io';

class DisplayHelper {
  static void clearScreen() {
    if (Platform.isWindows) {
      // Perintah cls untuk Windows biasanya tidak jalan langsung di terminal debug, 
      // tapi print baris baru cukup untuk membersihkan tampilan visual.
      print('\x1B[2J\x1B[0;0H'); 
    } else {
      print('\x1B[2J\x1B[0;0H'); // ANSI escape code untuk clear screen
    }
  }

  static void printHeader(String title) {
    print('=' * 40);
    print('  $title');
    print('=' * 40);
  }

  static void printSuccess(String msg) {
    print('✅ $msg');
  }

  static void printError(String msg) {
    print('❌ $msg');
  }

  static void printInfo(String msg) {
    print('ℹ️  $msg');
  }

  static void printWarning(String msg) {
    print('⚠️ $msg');
  }
}