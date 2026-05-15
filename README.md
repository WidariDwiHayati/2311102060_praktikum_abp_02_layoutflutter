# Penjelasan Widget UI

## 1. Container
Widget serbaguna yang bertindak seperti sebuah kotak kosong.  Anda dapat menggunakannya untuk mengatur ukuran (`width`, `height`), warna latar belakang (`color`), bentuk bingkai (`borderRadius`), serta batas luar/dalam (`margin`, `padding`) dari widget yang ada di dalamnya.

## 2. GridView
Digunakan untuk menampilkan elemen dalam bentuk kisi atau *grid* (baris dan kolom) yang bisa di-scroll.  Pada kode ini, digunakan `GridView.count` dengan `crossAxisCount: 3`, yang artinya layar dibagi rata menjadi 3 kolom.

## 3. ListView
Widget dasar untuk membuat daftar item yang tersusun secara berurutan (biasanya vertikal) dan bisa di-scroll.  Sangat cocok jika jumlah itemnya sedikit dan statis (diketik manual satu per satu).

## 4. ListView.builder
Versi lanjutan dari `ListView` yang jauh lebih efisien untuk menampilkan data berjumlah banyak atau dinamis (seperti dari variabel Array/List).  Widget ini hanya akan me-render item yang saat itu benar-benar terlihat di layar pengguna, sehingga sangat menghemat memori.

## 5. ListView.separated
Sama persis fungsinya dengan `ListView.builder`, tetapi memiliki fitur ekstra yaitu `separatorBuilder`. Fitur ini berfungsi untuk menyisipkan widget tambahan secara otomatis di antara setiap item list (biasanya digunakan untuk garis pembatas/divider).

## 6. Stack
Widget yang memungkinkan Anda menumpuk beberapa widget di atas satu sama lain layaknya lapisan (layer).  Widget yang ditulis pertama di dalam `children` akan berada di posisi paling bawah, dan widget berikutnya akan diletakkan di atasnya.
