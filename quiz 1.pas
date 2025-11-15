program HitungLuasBangunDatar;
uses crt;

{ Procedure untuk menghitung luas segitiga }
procedure HitungLuasSegitiga(alas, tinggi: real);
var
  luas: real;
begin
  // Menghitung luas segitiga dengan rumus: 1/2 * alas * tinggi
  luas := 0.5 * alas * tinggi;
  
  // Menampilkan hasil perhitungan
  writeln('Luas Segitiga = ', luas:0:2);
end;

{ Procedure untuk menghitung luas persegi panjang }
procedure HitungLuasPersegiPanjang(panjang, lebar: real);
var
  luas: real;
begin
  // Menghitung luas persegi panjang dengan rumus: panjang * lebar
  luas := panjang * lebar;
  
  // Menampilkan hasil perhitungan
  writeln('Luas Persegi Panjang = ', luas:0:2);
end;

{ Procedure untuk menghitung luas lingkaran }
procedure HitungLuasLingkaran(jari_jari: real);
var
  luas: real;
begin
  // Menghitung luas lingkaran dengan rumus: π * r²
  // Nilai π kita gunakan 3.14
  luas := 3.14 * jari_jari * jari_jari;
  
  // Menampilkan hasil perhitungan
  writeln('Luas Lingkaran = ', luas:0:2);
end;

{ Program Utama }
var
  pilihan: integer;    // Variabel untuk menyimpan pilihan menu
  a, t: real;         // Variabel untuk segitiga (alas, tinggi)
  p, l: real;         // Variabel untuk persegi panjang (panjang, lebar)
  r: real;            // Variabel untuk lingkaran (jari-jari)

begin
  clrscr;  // Membersihkan layar
  
  // Menampilkan menu pilihan
  writeln('=== PROGRAM HITUNG LUAS BANGUN DATAR ===');
  writeln;
  writeln('Pilih bangun datar yang ingin dihitung:');
  writeln('1. Segitiga');
  writeln('2. Persegi Panjang');
  writeln('3. Lingkaran');
  writeln;
  
  // Input pilihan dari user
  write('Masukkan pilihan (1-3): ');
  readln(pilihan);
  
  writeln;
  
  // Memproses pilihan user menggunakan case of
  case pilihan of
    1: begin  // Segitiga
         // Input alas dan tinggi
         write('Masukkan alas segitiga: ');
         readln(a);
         write('Masukkan tinggi segitiga: ');
         readln(t);
         writeln;
         
         // Memanggil procedure untuk menghitung luas segitiga
         HitungLuasSegitiga(a, t);
       end;
       
    2: begin  // Persegi Panjang
         // Input panjang dan lebar
         write('Masukkan panjang persegi panjang: ');
         readln(p);
         write('Masukkan lebar persegi panjang: ');
         readln(l);
         writeln;
         
         // Memanggil procedure untuk menghitung luas persegi panjang
         HitungLuasPersegiPanjang(p, l);
       end;
       
    3: begin  // Lingkaran
         // Input jari-jari
         write('Masukkan jari-jari lingkaran: ');
         readln(r);
         writeln;
         
         // Memanggil procedure untuk menghitung luas lingkaran
         HitungLuasLingkaran(r);
       end;
       
    else
      // Menangani pilihan yang tidak valid
      writeln('Pilihan tidak valid!');
  end;
  
  // Menunggu input sebelum menutup program
  writeln;
  writeln('Tekan Enter untuk keluar...');
  readln;
end.