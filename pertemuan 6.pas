uses crt;

{--------------------------------------------}
{ 1️⃣ Procedure Sederhana: Menampilkan Pesan  }
{--------------------------------------------}
preocedure sapa_users;
begin
    writeln('Selamat datang di live coding pertemuan 6');
end;

{----------------------------------------------------}
{ 2️⃣ Function dengan Parameter Array: Hitung Rata-rata }
{----------------------------------------------------}
funtion rata_rata( n : integer, data : array of integer): real;

var
    i, tottal : integer;
begin
    total := 0;
    for i := 0 to n - 1 do 
    //0 = 0 + 1; total = 1
    //1 = 1 + 2; total = 3
    //3 = 3 + 3; total = 6
        total := total + data[i];
    rata_rata := total / n;
    //
    //
end;
{---------------------------------------------}
{ 3️⃣ Function Rekursif: faktorial dari n!     }
{---------------------------------------------}
function faktorial(n: integer) : longint;
begin
    if n := 1 then 
        fsktorial := 1
    else
        fsktorial:= n * faktorial(n-1);
        {
        faktorial = 5 * faktorial(4); n = 4
        faktorial = 4 * faktorial(3); n = 3
        faktorial = 3 * faktorial(2); n = 2
        faktorial = 2 * faktorial(1); n = 1
        }


{---------------------------------------------}
{               PROGRAM UTAMA                 }
{---------------------------------------------}
var
 //MAIN PROGRAM 
begin
    clrscr;
    sapa_users;
    sapa_users;
    sapa_users;

    write('Masukkan jumlah angka: '); readln (n);

    for i := 1 to n do 
        begin
            write('data ke-', i, ': '); readln(bil[i]);
        end;
    //[1, 2, 3]
    writeln('rata-rata (pakai function): ', rata_rata(n,bil):0:2);
    //n = 3
    //bil = [1, 2, 3]


    write('masukkan angka faktorial : '); readln(nilai);
    writeln(faktorial(nilai))

end.