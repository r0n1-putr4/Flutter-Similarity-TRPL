import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/models/similarity_model.dart';
import 'package:http/http.dart' as http;

class PlagiatPage extends StatefulWidget {
  const PlagiatPage({super.key});

  @override
  State<PlagiatPage> createState() => _PlagiatPageState();
}

class _PlagiatPageState extends State<PlagiatPage> {
  TextEditingController judulController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<SimilarityModel> similarity(String judul) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiClient.BASE_URL}/similarity"),
        body: {"judul": judul},
      );

      return similarityModelFromJson(response.body);
    } catch (e) {
      return throw Exception("Error : $e");
    }
  }

  void showSimilarityResult(SimilarityModel data) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Hasil Analisis Similarity',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Persentase
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${data.similarity.similarity}%',
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        data.similarity.level,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const Text('Persentase Kemiripan Judul'),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Judul Usulan
                const Text(
                  'Judul Usulan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(data.similarity.judulUsulan),

                const SizedBox(height: 15),

                // Judul Database
                const Text(
                  'Judul Database',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(data.similarity.judulDb),

                const SizedBox(height: 15),

                // Kata Sama
                const Text(
                  'Kata yang Sama',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: data.similarity.kataSama.split(',').map((kata) {
                    return Chip(
                      label: Text(kata.trim()),
                      backgroundColor: Colors.blue.shade50,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                // Tombol Tutup
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Tutup'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Similarity Tugas Akhir",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
              ),
              SizedBox(height: 20),
              Text("Judul Tugas Akhir"),
              TextFormField(
                controller: judulController,
                keyboardType: TextInputType.multiline,
                minLines: 5,
                maxLines: 10,
                decoration: InputDecoration(
                  hintText: 'Masukkan Judul Tugas Akhir...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Judul tidak boleh kosong';
                  }
                  return null;
                },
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
                          final data = await similarity(judulController.text);

                          if (data.status) {
                            showSimilarityResult(data);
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
                        "PROSES",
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
    );
  }
}
