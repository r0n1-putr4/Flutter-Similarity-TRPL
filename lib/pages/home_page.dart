import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/session_manager.dart';
import 'package:project_trpl_similarity/pages/user/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    String? mail = SessionManager.getMail();
    return Scaffold(
      appBar: AppBar(
        title: Text("$mail"),
        actions: [
          GestureDetector(
            onTap: () async {
              await SessionManager.logOut();
              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            child: Icon(Icons.logout),
          ),
        ],
      ),
    );
  }
}
