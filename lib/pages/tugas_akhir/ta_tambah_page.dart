import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/models/delete_model.dart';
import 'package:http/http.dart' as http;
import 'package:project_trpl_similarity/pages/home_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/tugas_akhir_page.dart';

class TaTambahPage extends StatefulWidget {
  const TaTambahPage({super.key});

  @override
  State<TaTambahPage> createState() => _TaTambahPageState();
}

class _TaTambahPageState extends State<TaTambahPage> {
  TextEditingController judulController = TextEditingController();
  TextEditingController abstrakController = TextEditingController();
  TextEditingController tahunController = TextEditingController();
  //Key Form
  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<DeleteModel> insertTa(
    String judul,
    String abstrak,
    String tahun,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiClient.BASE_URL}/final-projects"),
        body: {"judul": judul, "abstrak": abstrak, "tahun": tahun},
      );

      return deleteModelFromJson(response.body);
    } catch (e) {
      return throw Exception("Error : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tugas Akhir")),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Tambah Tugas Akhir",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                ),
                SizedBox(height: 20),
                Text("Judul Tugas Akhir"),
                TextFormField(
                  controller: judulController,
                  decoration: InputDecoration(
                    hintText: "Masukan Judul",
                    prefixIcon: Icon(Icons.menu_book, color: Colors.red),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (val) {
                    return val!.isEmpty ? "NIM Tidak Boleh kosong" : null;
                  },
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 15),
                Text("Abstrak Tugas Akhir"),
                TextFormField(
                  controller: abstrakController,
                  keyboardType: TextInputType.multiline,
                  minLines: 5,
                  maxLines: 10,
                  decoration: InputDecoration(
                    hintText: 'Masukkan abstrak Tugas Akhir...',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Abstrak tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                Text("Tahun"),
                TextFormField(
                  controller: tahunController,
                  decoration: InputDecoration(
                    hintText: "Masukan Tahun",
                    prefixIcon: Icon(Icons.calendar_month, color: Colors.red),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  validator: (val) {
                    return val!.isEmpty ? "NIM Tidak Boleh kosong" : null;
                  },
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: isLoading
                      ? null
                      : () async {
                          bool formValid = _formKey.currentState!.validate();
                          if (!formValid) {
                            return;
                          }

                          setState(() => isLoading = true);

                          try {
                            final hasilInsert = await insertTa(
                              judulController.text,
                              abstrakController.text,
                              tahunController.text,
                            );
                            if (hasilInsert.status) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => HomePage(),
                                ),(route) => false,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(hasilInsert.message),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Terjadi kesalahan: $e"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } finally {
                            setState(() => isLoading = false);
                          }
                        },
                  child: isLoading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "SIMPAN",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
