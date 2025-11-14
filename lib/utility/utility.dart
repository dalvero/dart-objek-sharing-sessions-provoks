import 'dart:io';

class Utility {
  // PRINT MENU
  void printMenu(List<String> menu, String title){   
    // TODO: Lengkapi function ini untuk mencetak menu dengan format yang rapi 
  }

  // VALIDASI PILIHAN MENU
  int optionValidation(List<String> menu){
    stdout.write("> Silahkan pilih menu : ");  
    int option = int.tryParse(stdin.readLineSync()?.trim() ?? ' ') ?? -1;

    // TODO: Lengkapi function ini untuk memvalidasi input pilihan menu (kondisi pilihan di luar jangkauan menu)
    // if () {
    //   return -1;
    // }
    return option;
  }

  // PAUSE
  void pause(){
    stdout.write("Tekan ENTER untuk melanjutkan...");
    stdin.readLineSync();
  }

  // PRINT DIVIDER DENGAN JUDUL
  void printDividerWithTitle(String title, String char, int panjangGaris){
    final int titleLength = title.length;

    if (titleLength > panjangGaris) {
      stdout.write(title);
      return;
    }

    final int remainingChars = panjangGaris - titleLength;
    final int paddingKiri = remainingChars ~/ 2; 
    final int paddingKanan = remainingChars - paddingKiri;

    for (var i = 0; i < paddingKiri; i++) {
      stdout.write(char);
    }
    
    stdout.write(title);

    for (var i = 0; i < paddingKanan; i++) {
      stdout.write(char);
    }
    print("");
  }

  // PRINT DIVIDER  
  void printDivider(String char, int panjangGaris){
    // TODO: Lengkapi function ini untuk membuat garis pembatas dengan panjang tertentu
  }

  // PRINT SPACE
  void printSpace(){
    for (var i = 0; i < 50; i++){
      print("");
    }
  }
}