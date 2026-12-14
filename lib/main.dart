import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/tugas_akhir_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        )
      ),
      debugShowCheckedModeBanner: false,
      home: const TugasAkhirPage(),
    );
  }
}
