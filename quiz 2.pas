program CekBilanganPrima;
uses crt;

{ Function untuk menentukan apakah suatu bilangan prima atau tidak }
function IsPrime(n: integer): boolean;
var
  i, batas: integer;
begin
  // TODO 1: Handle bilangan kurang dari 2
  // Bilangan prima harus lebih besar dari 1
  if n < 2 then
  begin
    IsPrime := false;  // Bilangan < 2 pasti bukan prima
    exit;              // Keluar dari function
  end;
  
  // TODO 2: Handle bilangan 2
  // 2 adalah satu-satunya bilangan genap yang prima
  if n = 2 then
  begin
    IsPrime := true;   // 2 adalah bilangan prima
    exit;              // Keluar dari function
  end;
  
  // TODO 3: Handle bilangan genap
  // Semua bilangan genap selain 2 bukan prima
  if n mod 2 = 0 then
  begin
    IsPrime := false;  // Bilangan genap > 2 bukan prima
    exit;              // Keluar dari function
  end;
  
  // TODO 4: Cek faktor ganjil sampai akar kuadrat n
  // Kita hanya perlu mengecek sampai √n untuk efisiensi
  batas := trunc(sqrt(n)); // Batas pengecekan = akar kuadrat n
  i := 3;                  // Mulai dari 3 (bilangan ganjil pertama setelah 2)
  while i <= batas do
  begin
    // Jika n habis dibagi i, maka n bukan bilangan prima
    if n mod i = 0 then
    begin
      IsPrime := false;  // Ditemukan faktor, bukan prima
      exit;              // Keluar dari function
    end;
    i := i + 2;          // Loncat ke bilangan ganjil berikutnya
  end;
  
  // TODO 5: Return true jika lolos semua pengecekan
  // Jika tidak ditemukan faktor, maka n adalah bilangan prima
  IsPrime := true;
end;

{ Program Utama }
var
  num: integer;    // Variabel untuk menyimpan input user
  pilihan: char;   // Variabel untuk menyimpan pilihan mengulang

begin
  clrscr;  // Membersihkan layar
  
  // Loop utama program
  repeat
    // Menampilkan header program
    writeln('=== PROGRAM CEK BILANGAN PRIMA ===');
    writeln;
    
    // Meminta input dari user
    write('Masukkan sebuah bilangan: ');
    readln(num);
    
    // Memanggil function IsPrime dan menampilkan hasil
    if IsPrime(num) then
      writeln('Prima')      // Jika function return true
    else
      writeln('Non-Prima'); // Jika function return false
    
    // Memberi opsi untuk mengulang program
    writeln;
    write('Apakah Anda ingin mengulang? (Y/N): ');
    readln(pilihan);
    pilihan := upcase(pilihan);  // Konversi ke uppercase untuk memudahkan pengecekan
    
  until (pilihan = 'N');  // Ulangi sampai user memilih 'N'
  
  // Pesan penutup
  writeln('Terima kasih telah menggunakan program ini!');
  readln;  // Menunggu input sebelum menutup program
end.