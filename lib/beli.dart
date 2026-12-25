import 'package:flutter/material.dart';

class Pembelian extends StatefulWidget {
  const Pembelian({super.key});

  @override
  State<Pembelian> createState() => _PembelianState();
}

class _PembelianState extends State<Pembelian> {
  TextEditingController namaPembeli = TextEditingController();
  TextEditingController jumlahBeli = TextEditingController();
  String metodePembayaran = "Cash";
  String? produkDipilih;
  final Map<String, int> hargaProduk = {
    'Samsung S25 Ultra': 21000000,
    'Iphone 18 Pro Max': 51000000,
    'OPPO RENO ULTRA': 30000000,
    'MacBook Redmi': 1000000,
    'Laptop LOQ Lenovo': 11000000,
    'Vivo Ulra 12': 9000000,
    'Redmi Pro 17': 12000000,
    'Realme Ultra ': 10000000,
    'Huawei Smarthwatch': 13000000,
    'Garmin 615': 1650000,
  };
  bool pengiriman = false;
  bool asuransi = false;
  int totalHarga = 0;
  void hitungTotal() {
    if (namaPembeli.text.isEmpty ||
        produkDipilih == null ||
        jumlahBeli.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silahkan Lengkapi Data'),
        ),
      );
      return;
    }
    int harga = hargaProduk[produkDipilih!] ?? 0;
    int jumlah = int.tryParse(jumlahBeli.text) ?? 0;
    if (jumlah <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jumlah beli harus lebih dari 0'),
        ),
      );
      return;
    }
    int subTotal = harga * jumlah;
    int pengirimanB = pengiriman ? 15000 : 0;
    int asuransiB = asuransi ? 50000 : 0;
    int diskon = 0;
    if (metodePembayaran == 'Cash') {
      diskon = (subTotal * 0.05).toInt();
    }
    setState(() {
      totalHarga = (subTotal + pengirimanB + asuransiB) - diskon;
    });
  }

  void resetData() {
    setState(() {
      namaPembeli.clear();
      jumlahBeli.clear();
      produkDipilih = null;
      metodePembayaran = 'Cash';
      pengiriman = false;
      asuransi = false;
      totalHarga = 0;
    });
  }

  @override
  void dispose() {
    namaPembeli.dispose();
    jumlahBeli.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Online Shope Nisa",
          style: TextStyle(
              color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
        leading: const Icon(Icons.menu_book, size: 22, color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(
              height: 10,
            ),
            const Text(
              "Nama Pembeli",
              style: TextStyle(
                  color: Colors.green,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: namaPembeli,
              decoration: const InputDecoration(
                labelText: 'Masukkan nama Pembeli : ',
                labelStyle: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green, width: 2),
                ),
                prefixIcon: Icon(
                  Icons.people,
                  size: 15,
                  color: Colors.red,
                ),
              ),
              maxLength: 30,
            ),
            const SizedBox(
              height: 5,
            ),
            const SizedBox(
              height: 5,
            ),
            const Text(
              "Pilihan Produk",
              style: TextStyle(
                  color: Colors.green,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 5,
            ),
            DropdownButtonFormField(
              value: produkDipilih,
              decoration: const InputDecoration(
                labelText: 'Pilih Produk',
                labelStyle: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
                border: OutlineInputBorder(),
                prefixIcon: Icon(
                  Icons.shopping_cart,
                  size: 15,
                  color: Colors.red,
                ),
              ),
              items: hargaProduk.keys.map((produk) {
                return DropdownMenuItem(
                  value: produk,
                  child: Text(
                    "$produk - ${(hargaProduk[produk]!)}",
                    style: const TextStyle(
                        color: Colors.red,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  produkDipilih = value;
                });
              },
            ),
            const SizedBox(
              height: 5,
            ),
            const Text(
              "Jumlah Beli",
              style: TextStyle(
                  color: Colors.green,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: jumlahBeli,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Masukkan jumlah beli :',
                labelStyle: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green, width: 2),
                ),
                prefixIcon: Icon(
                  Icons.shopping_cart,
                  size: 15,
                  color: Colors.red,
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            const Text(
              "Metode Pembayaran",
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.green,
                  fontWeight: FontWeight.bold),
            ),
            RadioListTile<String>(
              title: const Text(
                "cash",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                "Diskon 5%",
                style: TextStyle(
                    color: Colors.green,
                    fontSize: 11,
                    fontWeight: FontWeight.bold),
              ),
              value: 'Cash',
              groupValue: metodePembayaran,
              onChanged: (value) {
                setState(() {
                  metodePembayaran = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text(
                "Transfer ",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
              value: 'Transfer',
              groupValue: metodePembayaran,
              onChanged: (value) {
                setState(() {
                  metodePembayaran = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text(
                "E-Wallet",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
              value: 'E-Wallet',
              groupValue: metodePembayaran,
              onChanged: (value) {
                setState(() {
                  metodePembayaran = value!;
                });
              },
            ),
            const Divider(),
            const Text(
              "Layanan Tambahan",
              style: TextStyle(
                  color: Colors.green,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
                title: const Text(
                  "Pengiriman Kota Padang",
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "Biaya Rp.15.000-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
                value: pengiriman,
                onChanged: (value) {
                  setState(() {
                    pengiriman = value!;
                  });
                }),
            CheckboxListTile(
                title: const Text(
                  "Ansuransi Kehilangan",
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "Biaya Rp.50.000-",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
                value: asuransi,
                onChanged: (value) {
                  setState(() {
                    asuransi = value!;
                  });
                }),
            const SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: hitungTotal,
                    icon: const Icon(Icons.calculate_outlined, size: 15),
                    label: const Text(
                      "HITUNG",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(15),
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: ElevatedButton.icon(
                  onPressed: resetData,
                  icon: const Icon(Icons.refresh, size: 15),
                  label: const Text("RESET"),
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(15),
                      foregroundColor: Colors.green),
                ))
              ],
            ),
            const SizedBox(
              height: 25,
            ),
            if (totalHarga > 0)
              Card(
                color: Colors.green.shade50,
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "TRANSAKSI PEMBELIAN",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.red),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Nama Pembeli: ${namaPembeli.text}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.black),
                      ),
                      Text(
                        'Jumlah Beli: ${jumlahBeli.text}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.black),
                      ),
                      Text(
                        'Produk Dibeli: $produkDipilih',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.black),
                      ),
                      Text(
                        'Cara Bayar: $metodePembayaran',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.black),
                      ),
                      if (pengiriman)
                        const Text(
                          'Biaya Pengiriman :Rp.15000-',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Colors.black),
                        ),
                      if (asuransi)
                        const Text(
                          'Biaya Asuransi: Rp.50000',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Colors.black),
                        ),
                      const SizedBox(
                        height: 25,
                      ),
                      Text(
                        'TOTAL BAYAR: $totalHarga',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.red),
                      ),
                    ],
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}
