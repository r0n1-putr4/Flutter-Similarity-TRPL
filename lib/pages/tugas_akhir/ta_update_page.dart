import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/models/delete_model.dart';
import 'package:http/http.dart' as http;
import 'package:project_trpl_similarity/models/tugas_akhir_model.dart';
import 'package:project_trpl_similarity/pages/home_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/tugas_akhir_page.dart';

class TaUpdatePage extends StatefulWidget {
  final ListJudulTa itemTa;
  const TaUpdatePage({super.key, required this.itemTa});

  @override
  State<TaUpdatePage> createState() => _TaUpdatePageState();
}

class _TaUpdatePageState extends State<TaUpdatePage> {
  TextEditingController judulController = TextEditingController();
  TextEditingController abstrakController = TextEditingController();
  TextEditingController tahunController = TextEditingController();
  //Key Form
  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;
  Future<DeleteModel> updateTa(
    String judul,
    String abstrak,
    String tahun,
    int id,
  ) async {
    try {
      final response = await http.put(
        Uri.parse("${ApiClient.BASE_URL}/final-projects/$id"),
        body: {"judul": judul, "abstrak": abstrak, "tahun": tahun},
      );

      return deleteModelFromJson(response.body);
    } catch (e) {
      return throw Exception("Error : $e");
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    judulController.text = widget.itemTa.judul;
    abstrakController.text = widget.itemTa.abstrak;
    tahunController.text = widget.itemTa.tahun;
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
                            final hasilUpdate = await updateTa(
                              judulController.text,
                              abstrakController.text,
                              tahunController.text,
                              widget.itemTa.id,
                            );
                            if (hasilUpdate.status) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (_) => HomePage()),
                                (route) => false,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(hasilUpdate.message),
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
