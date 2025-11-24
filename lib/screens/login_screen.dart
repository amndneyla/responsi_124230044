import 'package:flutter/material.dart';
import '../local/session.dart';
import 'categories_page.dart';

class LoginScreen extends StatelessWidget {
  final userC = TextEditingController();
  final passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: userC,
              decoration: InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: passC,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () async {
                if (userC.text.isEmpty || passC.text.isEmpty) return;

                await Session.saveUser(userC.text);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => CategoriesPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
