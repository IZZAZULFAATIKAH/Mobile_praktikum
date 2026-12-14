import 'dart:convert'; // Mengubah data antara format JSON dan objek Dart (encode/decode)
import 'package:flutter/material.dart'; // Paket utama komponen UI Material Design Flutter
import 'package:google_fonts/google_fonts.dart'; // Menggunakan jenis huruf (font) dari Google Fonts
import 'package:http/http.dart' as http; // Mengirim permintaan jaringan HTTP (POST, PUT, DELETE) ke API
import 'package:intl/intl.dart'; // Memformat tampilan tanggal dan waktu

// =========================================================
// 1. MODEL CLASS POST (Langkah f)
// Cetak biru (blueprint) ertugas mengubah format JSON dari internet menjadi objek Dart lewat Post.fromJson
// =========================================================
class Post {
  final int id; // Menyimpan ID unik dari post
  final int userId; // Menyimpan ID pengguna pembuat post
  final String title; // Menyimpan judul/nama post
  final String body; // Menyimpan isi/pekerjaan post
  final DateTime createdAt; // Menyimpan waktu pembuatan data di aplikasi

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  // Factory constructor untuk membuat objek Post dari data JSON (Langkah f)
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'], // Mengambil nilai 'id' dari respons JSON
      userId: json['userId'] ?? 1, // Default 1 jika null
      title: json['title'], // Mengambil teks 'title' dari JSON
      body: json['body'], // Mengambil teks 'body' dari JSON
      createdAt: DateTime.now(), // Waktu dicatat saat objek dibuat
    );
  }
}

// =========================================================
// 2. MAIN & MYAPP WIDGET (Langkah d & e)
// Titik awal eksekusi aplikasi dan konfigurasi tema global
// =========================================================
void main() {
  runApp(const MyApp()); // Menjalankan root widget MyApp pertama kali
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter CRUD Demo', // Judul aplikasi
      debugShowCheckedModeBanner: false, // Menghilangkan label "DEBUG" di pojok kanan atas
      theme: ThemeData(
        primaryColor: Colors.indigo[900], // Warna utama tema (biru indigo tua)
        colorScheme: ColorScheme.fromSwatch()
            .copyWith(secondary: Colors.lightBlueAccent), // Warna aksen sekunder
        scaffoldBackgroundColor: Colors.blueGrey[50], // Warna latar belakang layar utama
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo[900], // Warna latar bilah atas (AppBar)
          elevation: 4, // Ketebalan bayangan di bawah AppBar
          titleTextStyle: GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ), // Gaya huruf judul AppBar menggunakan font Montserrat
        ),
      ),
      home: const HomePage(), // Menentukan HomePage sebagai halaman awal
    );
  }
}

// =========================================================
// 3. HOMEPAGE STATEFUL WIDGET (Langkah g)
// Halaman utama dinamis untuk mengelola siklus operasi CRUD
// =========================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState(); // Menghubungkan widget dengan kelas pengelola state
}

class HomePageState extends State<HomePage> {
  // Variabel state untuk menyimpan data post (Langkah g)
  // Bernilai null saat awal/setelah dihapus, dan terisi objek Post setelah ditambah/diupdate
  Post? createdPost;

  // -------------------------------------------------------
  // METHOD CREATE (HTTP POST) - Langkah h
  // Mengirim data baru ke server REST API
  // -------------------------------------------------------
  Future<void> createPost(String title, String body) async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts'); // Alamat endpoint API tujuan

    try {
      // Mengirim request HTTP POST secara asinkron (await) agar aplikasi tidak macet/freeze
      final response = await http.post(
        url,
        headers: {'Content-type': 'application/json; charset=UTF-8'}, // Header penanda format JSON
        body: jsonEncode({'title': title, 'body': body, 'userId': 1}), // Mengubah data Dart ke string JSON
      );

      if (!mounted) return; // Memastikan halaman masih aktif sebelum mengubah state

      // Status code 201 menandakan server berhasil membuat data baru
      if (response.statusCode == 201) {
        final data = jsonDecode(response.body); // Mengubah respons JSON server menjadi Map
        setState(() {
          createdPost = Post.fromJson(data); // Memperbarui state dan me-render ulang tampilan
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Post berhasil ditambahkan!'),
            backgroundColor: Colors.green, // Notifikasi hijau tanda berhasil
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal menambahkan post'),
            backgroundColor: Colors.red, // Notifikasi merah jika gagal
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'), // Menangkap error jaringan/internet
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // -------------------------------------------------------
  // METHOD UPDATE (HTTP PUT) - Langkah m
  // Memperbarui data yang sudah ada di server
  // -------------------------------------------------------
  Future<void> updatePost(int id, String title, String body) async {
    // Endpoint ID 1 digunakan sesuai dukungan simulasi pada JSONPlaceholder
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');

    try {
      // Mengirim request HTTP PUT untuk mengganti data lama dengan data baru
      final response = await http.put(
        url,
        headers: {'Content-type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'id': 1,
          'title': title,
          'body': body,
          'userId': 1,
        }),
      );

      if (!mounted) return;

      // Status code 200 (OK) menandakan pembaruan data berhasil
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          // Memperbarui objek createdPost dengan data baru, waktu pembuatan tetap dipertahankan
          createdPost = Post(
            id: data['id'],
            userId: data['userId'] ?? createdPost!.userId,
            title: data['title'],
            body: data['body'],
            createdAt: createdPost!.createdAt,
          );
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Post berhasil diupdate!'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal mengupdate post'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // -------------------------------------------------------
  // METHOD DELETE (HTTP DELETE) - Langkah q
  // Menghapus data di server dan mereset tampilan UI
  // -------------------------------------------------------
  Future<void> deletePost(int id) async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/$id'); // Endpoint sesuai ID post

    try {
      // Mengirim permintaan penghapusan ke server
      final response = await http.delete(
        url,
        headers: {'Content-type': 'application/json; charset=UTF-8'},
      );

      if (!mounted) return;

      // Status code 200 menandakan penghapusan berhasil
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Post berhasil dihapus!'),
            backgroundColor: Colors.green,
          ),
        );
        setState(() {
          createdPost = null; // Mengembalikan state ke null agar layar kembali ke tampilan awal
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal menghapus post'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // -------------------------------------------------------
  // DIALOG TAMBAH POST - Langkah i
  // Menampilkan popup form input data baru
  // -------------------------------------------------------
  void showAddPostDialog() {
    final titleController = TextEditingController(); // Mengambil teks dari kolom Nama
    final bodyController = TextEditingController(); // Mengambil teks dari kolom Pekerjaan

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Post'), // Judul popup dialog
        content: Column(
          mainAxisSize: MainAxisSize.min, // Tinggi dialog menyesuaikan isi form
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Nama'), // Input Nama
            ),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Pekerjaan'), // Input Pekerjaan
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Menutup dialog tanpa menyimpan
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final title = titleController.text.trim(); // Menghapus spasi berlebih di awal/akhir teks
              final body = bodyController.text.trim();
              // Validasi input: memastikan kedua kolom tidak kosong
              if (title.isNotEmpty && body.isNotEmpty) {
                createPost(title, body); // Memanggil method HTTP POST
                Navigator.pop(context); // Menutup dialog
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Nama dan Pekerjaan harus diisi'),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo[900],
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------
  // DIALOG UPDATE POST - Langkah n
  // Menampilkan popup form edit yang sudah terisi data sebelumnya
  // -------------------------------------------------------
  void showUpdatePostDialog(Post currentPost) {
    // Mengisi TextField secara otomatis dengan data yang sedang ditampilkan
    final titleController = TextEditingController(text: currentPost.title);
    final bodyController = TextEditingController(text: currentPost.body);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Post'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Pekerjaan'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedTitle = titleController.text.trim();
              final updatedBody = bodyController.text.trim();
              if (updatedTitle.isNotEmpty && updatedBody.isNotEmpty) {
                updatePost(currentPost.id, updatedTitle, updatedBody); // Memanggil method HTTP PUT
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Nama dan Pekerjaan harus diisi'),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo[900],
            ),
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------
  // DIALOG KONFIRMASI DELETE - Langkah r
  // Menampilkan konfirmasi sebelum menghapus data agar tidak terhapus tidak sengaja
  // -------------------------------------------------------
  void showDeleteConfirmationDialog(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Apakah Anda yakin ingin menghapus post ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Membatalkan proses hapus
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Menutup dialog konfirmasi
              deletePost(id); // Menjalankan method HTTP DELETE
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red, // Warna merah menandakan aksi penghapusan
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------
  // TAMPILAN UTAMA (BUILD METHOD) - Langkah k, o, s
  // Merender antarmuka secara dinamis berdasarkan kondisi variabel createdPost
  // -------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo CRUD client-server'), // Judul pada bilah atas
      ),
      body: Center(
        // Operator ternary: jika createdPost kosong (null) tampilkan teks awal, jika ada tampilkan Card
        child: createdPost == null
            ? Text(
          'Demo CRUD client-server di Flutter',
          style: GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.indigo[900],
          ),
        )
            : ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card( // Wadah kartu untuk menampilkan detail hasil data (operasi Read)
                elevation: 8,
                shadowColor: Colors.indigo.withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row dengan Title dan PopupMenu (Langkah o & s)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              createdPost!.title, // Menampilkan Nama dari state
                              style: GoogleFonts.montserrat(
                                fontSize: 26,
                                fontWeight: FontWeight.w700,
                                color: Colors.indigo[900],
                              ),
                            ),
                          ),
                          // Menu titik tiga di pojok kanan Card untuk opsi Update dan Delete
                          PopupMenuButton<String>(
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'update',
                                child: Text('Update'),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete'),
                              ),
                            ],
                            onSelected: (value) {
                              if (value == 'update') {
                                if (createdPost != null) {
                                  showUpdatePostDialog(createdPost!); // Membuka dialog edit
                                }
                              } else if (value == 'delete') {
                                if (createdPost != null) {
                                  showDeleteConfirmationDialog(
                                    createdPost!.id, // Membuka dialog konfirmasi hapus
                                  );
                                }
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        createdPost!.body, // Menampilkan Pekerjaan dari state
                        style: GoogleFonts.openSans(
                          fontSize: 18,
                          height: 1.5,
                          color: Colors.blueGrey[900],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'id: ${createdPost!.id}', // Menampilkan ID yang dikembalikan server
                        style: GoogleFonts.openSans(
                          fontSize: 14,
                          color: Colors.blueGrey[600],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'userID: ${createdPost!.userId}', // Menampilkan userID
                        style: GoogleFonts.openSans(
                          fontSize: 14,
                          color: Colors.blueGrey[600],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        // Memformat waktu pembuatan menjadi format tanggal & jam WIB
                        DateFormat("dd MMMM yyyy, HH:mm 'WIB'")
                            .format(createdPost!.createdAt),
                        style: GoogleFonts.openSans(
                          fontSize: 14,
                          color: Colors.blueGrey[600],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      // Floating Action Button (Langkah j)
      // Tombol melayang (+) di pojok kanan bawah untuk membuka form tambah data
      floatingActionButton: FloatingActionButton(
        onPressed: showAddPostDialog,
        backgroundColor: Colors.indigo[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
    );
  }
}