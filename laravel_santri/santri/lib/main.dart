import 'package:flutter/material.dart';
import 'package:http/http.dart'
    as http; //untuk komunikasi dengan API (GET, POST, PUT, DELETE).
import 'dart:convert'; //untuk ubah data JSON ke Map/ List dan sebaliknya.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue, // warna AppBar
          titleTextStyle: TextStyle(
            color: Colors.white, // warna title
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
        ),
      ),
      home: const SantriPage(), //halaman yang pertama muncul.
    );
  }
}

class SantriPage extends StatefulWidget {
  const SantriPage({super.key});

  @override
  State<SantriPage> createState() => _SantriPageState();
}

class _SantriPageState extends State<SantriPage> {
  List santriList = [];
  final String baseUrl = "http://192.168.1.187:8000/api/santri"; //ipconfig

  // READ
  Future<void> fetchSantri() async {
    var response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      setState(() {
        santriList = json.decode(response.body);
      });
    }
  }

  // CREATE
  Future<void> addSantri(String nama, String jurusan) async {
    var response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'nama': nama, 'jurusan': jurusan}),
    );
    print(response.statusCode);
    print(response.body);
    fetchSantri();
  }

  // UPDATE
  Future<void> updateSantri(int id, String nama, String jurusan) async {
    var response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {'Content-Type': 'application/json'}, // harus JSON
      body: jsonEncode({'nama': nama, 'jurusan': jurusan}), // harus JSON
    );
    print(response.statusCode);
    print(response.body);
    fetchSantri();
  }

  // DELETE
  Future<void> deleteSantri(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
    fetchSantri();
  }

  @override
  void initState() {
    super.initState();
    fetchSantri();
  }

  void showForm({int? id, String? nama, String? jurusan}) {
    TextEditingController namaCtrl = TextEditingController(text: nama ?? "");
    TextEditingController jurusanCtrl = TextEditingController(
      text: jurusan ?? "",
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(id == null ? "Tambah Santri" : "Edit Santri"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaCtrl,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: jurusanCtrl,
              decoration: const InputDecoration(labelText: "Jurusan"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (id == null) {
                addSantri(namaCtrl.text, jurusanCtrl.text);
              } else {
                updateSantri(id, namaCtrl.text, jurusanCtrl.text);
              }
              Navigator.pop(context);
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //show diapps nya
    return Scaffold(
      appBar: AppBar(title: const Text("Santri")),
      body: santriList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: santriList.length,
              // print(santri);
              itemBuilder: (context, index) {
                var santri = santriList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.blue[50],
                  child: ListTile(
                    title: Text(
                      santri['nama'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                    subtitle: Text(
                      santri['jurusan'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => showForm(
                            id: santri['id'],
                            nama: santri['nama'],
                            jurusan: santri['jurusan'],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteSantri(santri['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
