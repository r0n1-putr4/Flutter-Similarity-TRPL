import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/models/tugas_akhir_model.dart';
import 'package:http/http.dart' as http;

class TugasAkhirPage extends StatefulWidget {
  const TugasAkhirPage({super.key});

  @override
  State<TugasAkhirPage> createState() => _TugasAkhirPageState();
}

class _TugasAkhirPageState extends State<TugasAkhirPage> {
  late Future<TugasAkhirModel> _tugasAkhir;

  Future<TugasAkhirModel> getTugasAkhir() async {
    try {
      final response = await http.get(
        Uri.parse("${ApiClient.BASE_URL}/final-projects"),
      );
      return tugasAkhirModelFromJson(response.body);
    } catch (e) {
      return throw Exception("Error : $e");
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tugasAkhir = getTugasAkhir();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List Judul Tugas Akhir")),
      body: FutureBuilder<TugasAkhirModel>(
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
                ListJudulTa itemJudulTa = snapshot.data!.listJudulTa[index];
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
                          title: Text(itemJudulTa.judul,textAlign: TextAlign.justify,),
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
    );
  }
}
