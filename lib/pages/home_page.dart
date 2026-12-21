import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/session_manager.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    String? mail = SessionManager.getMail();
    return Scaffold(
      appBar: AppBar(
        title: Text("$mail"),
      ),

    );
  }
}

