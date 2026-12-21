import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/session_manager.dart';
import 'package:project_trpl_similarity/pages/home_page.dart';
import 'package:project_trpl_similarity/pages/user/login_page.dart';

void main() async {
  //memastikan Flutter siap menjalankan plugin
  WidgetsFlutterBinding.ensureInitialized();

  //mempersiapkan SharedPreferences
  //memastikan SharedPreferences selesai diinisialisasi sebelum aplikasi dijalankan.
  await SessionManager.init();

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
      home: SessionManager.isLogin()
          ? const HomePage()
          : const LoginPage(),
    );
  }
}
