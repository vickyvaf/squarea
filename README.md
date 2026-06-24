# Program Luas Bujur Sangkar (ARM64 Assembly)

Program ini dibuat menghitung luas bujur sangkar menggunakan bahasa pemrograman Assembly (ARM64) pada sistem macOS (Apple Silicon).

## Deskripsi Program
Program menerima masukan berupa dua bilangan bulat (Sisi 1 dan Sisi 2) untuk dihitung luasnya:
1. **Validasi Input**:
   - Input harus berupa bilangan positif (> 0).
   - Nilai Sisi 1 dan Sisi 2 harus sama (karena menghitung bujur sangkar/persegi).
2. **Proses Perkalian**:
   - Proses perkalian dilakukan secara manual menggunakan penjumlahan berulang (*looping*) sesuai ketentuan tugas, tanpa menggunakan instruksi perkalian (`mul`).
3. **Kategori Luas**:
   - Luas < 500: `BUJUR SANGKAR KECIL`
   - Luas 500 - 999: `BUJUR SANGKAR SEDANG`
   - Luas >= 1000: `BUJUR SANGKAR BESAR`
4. **Keluar Program**:
   - Masukkan nilai `1001` pada Sisi 1 untuk keluar dari program.

---

## Cara Menjalankan Program

### 1. Menggunakan Shell Script (`build.sh`)
Cara termudah adalah dengan menggunakan skrip `build.sh` yang sudah disediakan:

```bash
# Berikan izin eksekusi pada build.sh (hanya perlu sekali)
chmod +x build.sh

# Kompilasi program
./build.sh

# Jalankan program
./main
```

### 2. Secara Manual (Langkah demi Langkah)
Jika ingin melakukan kompilasi secara manual menggunakan terminal, jalankan perintah berikut:

1. **Assemble berkas source code (`main.asm`) menjadi objek berkas (`main.o`)**:
   ```bash
   as -o main.o main.asm
   ```

2. **Lakukan Linking (`ld`) dengan pustaka sistem macOS**:
   ```bash
   ld -o main main.o \
     -macos_version_min 14.0.0 \
     -lSystem \
     -syslibroot "$(xcrun -sdk macosx --show-sdk-path)" \
     -e _main \
     -arch arm64
   ```

3. **Jalankan program**:
   ```bash
   ./main
   ```
