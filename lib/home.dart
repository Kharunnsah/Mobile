import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  // final username = TextEditingController(); object
  String userN = "";
  String passW = "";
  void getDataLogin() {
    setState(() {
      userN = username.text;
      passW = password.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.menu,
            size: 22,
            color: Colors.white,
          ),
        ),
        title: const Text(
          "Politeknik Negeri Padang",
          style: TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade500,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search,
              size: 22,
              color: Colors.white,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.add_a_photo_outlined,
              size: 22,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.fromLTRB(40, 20, 40, 15),
              child: Text(
                "Login Page",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 20, 40, 15),
              child: TextField(
                controller: username,
                decoration: const InputDecoration(
                  hintText: "user name:",
                  hintStyle: TextStyle(
                      color: Colors.blue,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                  labelText: "user name",
                  labelStyle: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                  suffixIcon: Align(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: Icon(Icons.face_2_outlined),
                  ),
                  filled: true,
                  fillColor: Color.fromARGB(255, 231, 250, 231),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    borderRadius: BorderRadius.all(
                      Radius.circular(25),
                    ),
                  ),
                ),
                maxLength: 20,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 0, 40, 15),
              child: TextField(
                controller: password,
                decoration: const InputDecoration(
                  hintText: "password:",
                  hintStyle: TextStyle(
                      color: Colors.blue,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                  labelText: "password",
                  labelStyle: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                  suffixIcon: Align(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: Icon(
                      Icons.password_outlined,
                      color: Colors.red,
                    ),
                  ),
                  filled: true,
                  fillColor: Color.fromARGB(255, 231, 250, 231),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 2, style: BorderStyle.solid),
                    borderRadius: BorderRadius.all(
                      Radius.circular(25),
                    ),
                  ),
                ),
                maxLength: 10,
              ),
            ),
            SizedBox(
              height: 45,
              width: 175,
              child: ElevatedButton(
                onPressed: getDataLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(width: 2, color: Colors.red),
                  ),
                ),
                child: const Text(
                  "LOGIN",
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 30, 40, 100),
              child: Text(
                "Data Login Page: \nUsername : $userN  \nPassword:$passW",
                style: const TextStyle(
                    color: Colors.green,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
