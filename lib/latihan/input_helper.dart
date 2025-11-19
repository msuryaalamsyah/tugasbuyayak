import 'dart:io';

class InputHelper {
  static String readString(String prompt) {
    stdout.write('$prompt: ');
    return stdin.readLineSync()?.trim() ?? '';
  }

  static int readInt(String prompt, {int? min, int? max}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync();
      final number = int.tryParse(input ?? '');
      if (number != null) {
        if ((min == null || number >= min) && (max == null || number <= max)) {
          return number;
        }
      }
      print('⚠️ Masukkan angka valid${min != null ? ' (min $min)' : ''}${max != null ? ' (max $max)' : ''}.');
    }
  }

  static double readDouble(String prompt, {double? min}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync();
      final number = double.tryParse(input ?? '');
      if (number != null) {
        if (min == null || number >= min) {
          return number;
        }
      }
      print('⚠️ Masukkan angka desimal valid${min != null ? ' (min $min)' : ''}.');
    }
  }

  static String readChoice(String prompt, List<String> options) {
    print('\n$prompt:');
    for (var i = 0; i < options.length; i++) {
      print('${i + 1}. ${options[i]}');
    }
    final index = readInt('Pilih (1-${options.length})', min: 1, max: options.length);
    return options[index - 1];
  }

  static bool readYesNo(String prompt) {
    while (true) {
      stdout.write('$prompt (y/n): ');
      final input = stdin.readLineSync()?.toLowerCase().trim();
      if (input == 'y' || input == 'ya') return true;
      if (input == 'n' || input == 'tidak') return false;
    }
  }

  static void pause() {
    stdout.write('\nTekan Enter untuk melanjutkan...');
    stdin.readLineSync();
  }
}