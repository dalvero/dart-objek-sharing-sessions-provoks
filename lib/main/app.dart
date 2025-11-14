import 'dart:io';
import 'package:belajar_dart_objek/models/mahasiswa.dart';
import 'package:belajar_dart_objek/repository/repo_mahasiswa.dart';
import 'package:belajar_dart_objek/utility/utility.dart';


class App {
  // INSTANCE REPOSITORY
  final RepoMahasiswa repo = RepoMahasiswa();

  // OPTION MENU
  List<String> mainMenu = [
    'Tambah Mahasiswa',
    'Tampilkan Semua Mahasiswa',
    'Cari Mahasiswa (berdasarkan NIM)',
    'Update Mahasiswa',
    'Hapus Mahasiswa',    
  ];

  App();

  // FUNGSI UTAMA RUN
  static void run() {    
    App().showMenu();
  }
  
  void showMenu() {
    bool isExit = false;    
    
    do {
      
      Utility().printSpace();
      Utility().printDivider("=", 50);
      Utility().printMenu(mainMenu, "MENU UTAMA");
      int option = Utility().optionValidation(mainMenu);
      
      switch (option) {
        case 1:
          // TODO: Buat function createMahasiswa dibawah yang isinya
          // logika input data mahasiswa baru dan panggil repo.tambahMahasiswa() didalamnya
          createMahasiswa();
          Utility().pause();
          break;
        case 2:
          // TODO: Panggil repo.tampilkanSemuaMahasiswa()
          Utility().pause();
          break;
        case 3:
          // TODO: Input NIM, validasi dan panggil repo.getMahasiswaByNim()
          break;

        case 4:
          // TODO: Buat function updateMahasiswaByNim() dibawah yag isinya
          // logika Input NIM dan data baru, lalu panggil repo.updateMahasiswa() didalamnya
          break;

        case 5:
          // TODO: Buat function deleteMahasiswaByNim() dibawah yang isinya
          // logika Input NIM dan panggil repo.hapusMahasiswa()
          break;

        case 0:
          print("Keluar dari aplikasi...");
          isExit = true;
          break;

        default:
      }
    } while (!isExit);
  }

  // FUNCTION CREATE MAHASISWA
  void createMahasiswa(){
    Mahasiswa mhs = Mahasiswa.empty();

    // INPUT USER
    stdout.write("Masukkan Nama\t\t: ");
    mhs.name = stdin.readLineSync()?.trim() ?? '';   
    stdout.write("Masukkan NIM\t\t: ");
    mhs.nim = stdin.readLineSync()?.trim() ?? '';     
    stdout.write("Masukan Fakultas\t: ");
    mhs.fakultas = stdin.readLineSync()?.trim() ?? '';
    stdout.write("Masukan Prodi\t\t: ");
    mhs.prodi = stdin.readLineSync()?.trim() ?? '';
    repo.tambahMahasiswa(mhs);
  }

  // FUNCTION UPDATE MAHASISWA BY NIM
  void updateMahasiswaByNim(){
    // TODO: Lengkapi function ini untuk mengupdate data mahasiswa baru    
    // TODO: Input NIM yang akan diupdate
    Mahasiswa? existingMhs = repo.getMahasiswaByNim(nim);    

    // INPUT DATA BARU
    Mahasiswa updateMhs = Mahasiswa.empty();   

    // TODO: Input data baru dari user dan simpan di updateMhs 

    // PANGGIL UPDATE MAHASISWA DI REPOSITORY
    repo.updateMahasiswa(nim, updateMhs);
  }

  // FUNCTION DELETE MAHASISWA
  void deleteMahasiswaByNim(){
    // TODO: Lengkapi function ini untuk menghapus data mahasiswa berdasarkan NIM    
    //    
    stdout.write("Masukkan NIM\t\t: ");
    nim = stdin.readLineSync()?.trim() ?? '';

    Mahasiswa? mhs = repo.getMahasiswaByNim(nim);

    // TODO: Lengkapi proses validasi ini dan jika nim ditemukan panggil repo.hapusMahasiswa()
    if () {      
      print("Mahasiswa dengan NIM $nim berhasil dihapus.");
    } else {
      print("Mahasiswa dengan NIM $nim tidak ditemukan.");
      print("Gagal menghapus mahasiswa.");
    }
  }
}
