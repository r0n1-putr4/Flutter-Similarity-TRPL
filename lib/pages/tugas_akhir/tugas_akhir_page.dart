import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/config/session_manager.dart';
import 'package:project_trpl_similarity/models/delete_model.dart';
import 'package:project_trpl_similarity/models/tugas_akhir_model.dart';
import 'package:http/http.dart' as http;
import 'package:project_trpl_similarity/pages/home_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/plagiat_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/ta_tambah_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/ta_update_page.dart';
import 'package:project_trpl_similarity/pages/user/login_page.dart';

class TugasAkhirPage extends StatefulWidget {
  const TugasAkhirPage({super.key});

  @override
  State<TugasAkhirPage> createState() => _TugasAkhirPageState();
}

class _TugasAkhirPageState extends State<TugasAkhirPage> {
  late Future<TugasAkhirModel> _tugasAkhir;

  Future<TugasAkhirModel> getTugasAkhir([String judul = ""]) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiClient.BASE_URL}/final-projects")
            .replace(queryParameters: {'judul': judul}),
      );
      return tugasAkhirModelFromJson(response.body);
    } catch (e) {
      return throw Exception("Error : $e");
    }
  }

  Future<void> deleteTugasAkhir(int id) async {
    // simpan messenger sebelum await agar aman dipakai setelahnya
    final messenger = ScaffoldMessenger.of(context);

    try {
      final response = await http.delete(
        Uri.parse("${ApiClient.BASE_URL}/final-projects/$id"),
      );

      // ubah balasan server ({"status": ..., "message": ...}) menjadi objek
      final hasil = deleteModelFromJson(response.body);
      if (!mounted) return;

      if (hasil.status) {
        // hapus item dari list, tanpa memuat ulang data dari server
        setState(() {
          // _daftar.removeWhere((item) => item.id == id);
          _tugasAkhir = getTugasAkhir();
        });

        messenger.showSnackBar(
          SnackBar(content: Text(hasil.message), backgroundColor: Colors.green),
        );
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text(hasil.message), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text("Terjadi kesalahan: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void konfirmasi(ListJudulTa itemTa) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          icon: Icon(Icons.check_circle, color: Colors.green, size: 60),
          title: Text('Konfirmasi'),
          content: Text('Apakah Anda yakin menghapus? ${itemTa.judul}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                deleteTugasAkhir(itemTa.id);
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkLogin();
    _tugasAkhir = getTugasAkhir();
  }

  Future<void> checkLogin() async {
    bool status = await SessionManager.isLogin();

    if (!mounted) return;

    if (status) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List Judul Tugas Akhir"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(Icons.plagiarism),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PlagiatPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<TugasAkhirModel>(
              future: _tugasAkhir,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Tidak Terhubung ke API"));
                } else if (snapshot.data!.listJudulTa.isEmpty) {
                  return Center(child: Text("Data Kosong/Tidak Ditemukan"));
                } else {
                  return ListView.builder(
                    itemCount: snapshot.data!.listJudulTa.length,
                    itemBuilder: (context, index) {
                      final itemJudulTa = snapshot.data!.listJudulTa[index];
                      index++;
                      return Card(
                        child: Padding(
                          padding: EdgeInsets.all(2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListTile(
                                leading: ExcludeSemantics(
                                  child: CircleAvatar(child: Text('$index')),
                                ),
                                title: Text(
                                  itemJudulTa.judul,
                                  textAlign: TextAlign.justify,
                                ),
                                trailing: PopupMenuButton(
                                  onSelected: (value) {
                                    if (value == 'edit') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              TaUpdatePage(itemTa: itemJudulTa),
                                        ),
                                      );
                                    } else if (value == 'delete') {
                                      konfirmasi(itemJudulTa);
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    PopupMenuItem(
                                      value: 'edit',
                                      child: Row(
                                        children: [
                                          Icon(Icons.edit, size: 20),
                                          SizedBox(width: 10),
                                          Text('Edit'),
                                        ],
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.delete,
                                            size: 20,
                                            color: Colors.red,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            'Delete',
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => TaTambahPage()),
          );
        },
      ),
    );
  }
}
