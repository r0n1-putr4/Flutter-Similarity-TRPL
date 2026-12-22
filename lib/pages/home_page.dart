import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/config/session_manager.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/historis_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/plagiat_page.dart';
import 'package:project_trpl_similarity/pages/tugas_akhir/tugas_akhir_page.dart';
import 'package:project_trpl_similarity/pages/user/login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? name = SessionManager.getFullname();
  int _selectedPage = 0;

  void _klikBottomNav(int index) {
    setState(() {
      _selectedPage = index;
    });
  }

  List<Widget> _pages = [TugasAkhirPage(), PlagiatPage(), HistorisPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name!),
        actions: [
          GestureDetector(
            onTap: () async {
              await SessionManager.logOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
                (route) => false,
              );
            },
            child: Icon(Icons.logout),
          ),
          SizedBox(width: 5),
        ],
      ),
      body: Center(child: _pages[_selectedPage]),
      bottomNavigationBar: BottomNavigationBar(
        onTap: _klikBottomNav,
        currentIndex: _selectedPage,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade500,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Tugas Akhir",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.document_scanner),
            label: "Similarity",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Historis"),
        ],
      ),
    );
  }
}
