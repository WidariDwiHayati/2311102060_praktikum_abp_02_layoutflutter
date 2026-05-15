## Penjelasan Widget UI

### 1. Container

**Penjelasan:**
Widget serbaguna yang bertindak seperti sebuah kotak kosong.  Anda dapat menggunakannya untuk mengatur ukuran (`width`, `height`), warna latar belakang (`color`), bentuk bingkai (`borderRadius`), serta batas luar/dalam (`margin`, `padding`) dari widget yang ada di dalamnya.

**Bagian Kode:**

```dart
Container(
  width: double.infinity,
  height: 120,
  decoration: BoxDecoration(
    color: Colors.purple[200],
    borderRadius: BorderRadius.circular(12),
  ),
)

```

---

### 2. Stack

**Penjelasan:**
Widget yang memungkinkan Anda menumpuk beberapa widget di atas satu sama lain layaknya lapisan (layer).  Widget yang ditulis pertama di dalam `children` akan berada di posisi paling bawah, dan widget berikutnya akan diletakkan di atasnya.

**Bagian Kode:**

```dart
Stack(
  alignment: Alignment.center,
  children: [
    Container( /* Kotak Ungu (Layer Bawah) */ ),
    Container( /* Kotak Hijau (Layer Tengah) */ ),
    const Text( /* Teks (Layer Paling Atas) */ ),
  ],
)

```

---

### 3. GridView

**Penjelasan:**
Digunakan untuk menampilkan elemen dalam bentuk kisi atau *grid* (baris dan kolom) yang bisa di-scroll.  Pada kode ini, digunakan `GridView.count` dengan `crossAxisCount: 3`, yang artinya layar dibagi rata menjadi 3 kolom.

**Bagian Kode:**

```dart
GridView.count(
  shrinkWrap: true, 
  physics: const NeverScrollableScrollPhysics(), 
  crossAxisCount: 3, 
  crossAxisSpacing: 10,
  mainAxisSpacing: 10,
  childAspectRatio: 1, 
  children: List.generate(6, (index) {
    return Container( /* Isi kotak-kotak Grid */ );
  }),
)

```

---

### 4. ListView

**Penjelasan:**
Widget dasar untuk membuat daftar item yang tersusun secara berurutan (biasanya vertikal) dan bisa di-scroll.  Sangat cocok jika jumlah itemnya sedikit dan statis (diketik manual satu per satu).

**Bagian Kode:**

```dart
ListView(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  children: [
    ListTile( /* Item A */ ),
    ListTile( /* Item B */ ),
    ListTile( /* Item C */ ),
  ],
)

```

---

### 5. ListView.builder

**Penjelasan:**
Versi lanjutan dari `ListView` yang jauh lebih efisien untuk menampilkan data berjumlah banyak atau dinamis (seperti dari variabel Array/List).  Widget ini hanya akan me-render item yang saat itu benar-benar terlihat di layar pengguna, sehingga sangat menghemat memori.

**Bagian Kode:**

```dart
ListView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  itemCount: dataArray.length,
  itemBuilder: (context, index) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: const Icon(Icons.data_array, color: Colors.green),
        title: Text('Data dari Array: ${dataArray[index]}'),
      ),
    );
  },
)

```

---

### 6. ListView.separated

**Penjelasan:**
Sama persis fungsinya dengan `ListView.builder`, tetapi memiliki fitur ekstra yaitu `separatorBuilder`. Fitur ini berfungsi untuk menyisipkan widget tambahan secara otomatis di antara setiap item list (biasanya digunakan untuk garis pembatas/divider).

**Bagian Kode:**

```dart
ListView.separated(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  itemCount: 4,
  separatorBuilder: (context, index) {
    return Divider(
      color: Colors.purple[200],
      thickness: 2,
      height: 1, 
    );
  },
  itemBuilder: (context, index) {
    return ListTile(
      leading: Icon(Icons.format_list_bulleted, color: Colors.purple[400]),
      title: Text('List Item ke-${index + 1}'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  },
)

```
