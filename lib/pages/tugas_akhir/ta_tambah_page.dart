import 'package:material_ui/material_ui.dart';

class TaTambahPage extends StatefulWidget {
  const TaTambahPage({super.key});

  @override
  State<TaTambahPage> createState() => _TaTambahPageState();
}

class _TaTambahPageState extends State<TaTambahPage> {
  TextEditingController judulController = TextEditingController();
  TextEditingController abstrakController = TextEditingController();
  //Key Form
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tugas Akhir")),
      body: Form(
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
                controller: judulController,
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
                  style: ElevatedButton.styleFrom (
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white
                  ),
                  onPressed: (){}, child: Text("SIMPAN"))
            ],
          ),
        ),
      ),
    );
  }
}
