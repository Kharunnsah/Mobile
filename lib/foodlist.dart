import 'package:flutter/material.dart';

class FoodList extends StatefulWidget {
  const FoodList({super.key});

  @override
  State<FoodList> createState() => _FoodListState();
}

class _FoodListState extends State<FoodList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.face,
            size: 20,
            color: Colors.white,
          ),
        ),
        title: const Text(
          "Daftar Menu ",
          style: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade500,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search,
              size: 20,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Card(
        margin: const EdgeInsets.all(15),
        elevation: 20,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(20),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const SizedBox(height: 20),
              const Text(
                "Cafe Nisa",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              ListTile(
                leading: Image.asset(
                  './lib/image/ayambetutu.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Ayam Betutu      RP. 50000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "1 ekor ayam kampung atau ayam pejantan, 3 batang serai, yang dimasak hingga meresap",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/puding.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Puding      RP. 25000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "hidangan penutup atau dessert bercita rasa cokelat yang bertekstur lembut, halus, dan manis",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/mie.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Mie Goreng      RP. 15000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "Hidangan mi yang dimasak dengan cara digoreng atau ditumis dengan bumbu khas,",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/cake.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Cake      RP. 15000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "kue lezat bertekstur lembut dan lembab dengan rasa cokelat yang kaya dan pekat",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/seafod.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Seafod saus padang      RP. 10000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "hidangan yang dimasak dengan kuah kental berwarna kemerahan, bercita rasa pedas",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/ayambakar.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Ayam Bakar      RP. 65000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "1 kg ayam (potong sesuai selera, cuci bersih)5 sdm kecap manis2 lembar daun salam dan daun jeruk",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/ayamgeprek.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Ayam Geprek     RP. 20000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  " Daging ayam dipukul atau diulek bersama sambal sampai agak hancur agar bumbunya meresap",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/cumi.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Cumi asam pedas      RP. 80000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "isajikan dengan bumbu iris atau bumbu halus cabai yang kental, dan meresap",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/sup.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Sup      RP. 25000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "hidangan berkuah hangat dan gurih dari potongan daging sapi empuk serta berbagai macam sayuran",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Image.asset(
                  './lib/image/rawon.jpg',
                  width: 120,
                  height: 120,
                ),
                title: const Text(
                  "Rawon    RP. 30000,-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "Menggunakan bawang merah, bawang putih, ketumbar, lengkuas, serai, dan daun jeruk.",
                  style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.normal),
                ),
                trailing: const Column(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
