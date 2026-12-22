import 'package:material_ui/material_ui.dart';
import 'package:project_trpl_similarity/config/api_client.dart';
import 'package:project_trpl_similarity/config/session_manager.dart';
import 'package:project_trpl_similarity/models/login_model.dart';
import 'package:http/http.dart' as http;
import 'package:project_trpl_similarity/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<LoginModel> login() async {
    try {
      final response = await http.post(
        Uri.parse("${ApiClient.BASE_URL}/user"),
        body: {
          "email": username.text.toString(),
          "password": password.text.toString(),
        },
      );

      return loginModelFromJson(response.body);
    } catch (e) {
      return throw Exception("Error : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/bg_app.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 25),
                Center(
                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 30),

                Text("Username"),
                TextFormField(
                  controller: username,
                  decoration: InputDecoration(
                    hintText: "rn.putra@gmail.com",
                    prefixIcon: Icon(Icons.email, color: Colors.red),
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

                Text("Password"),
                TextFormField(
                  controller: password,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "******",
                    prefixIcon: Icon(Icons.key, color: Colors.red),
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

                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    // Full width, height: 50
                    backgroundColor: Colors.blue,
                    // Change button color
                    foregroundColor: Colors.white, // Change text color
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
                            final hasilLogin = await login();

                            if (hasilLogin.status) {
                              await SessionManager.saveSession(
                                hasilLogin.dataUser!.id,
                                hasilLogin.dataUser!.name,
                                hasilLogin.dataUser!.email,
                                hasilLogin.dataUser!.is_admin
                              );

                              if (!context.mounted) return;

                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const HomePage(),
                                ),
                                (route) => false,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(hasilLogin.message),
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
                          "LOGIN",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
