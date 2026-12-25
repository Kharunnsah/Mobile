//import 'package:flutter/material.dart';
//import 'package:project1/barang.dart';

class Barang {
  final int id;
  final String nama;
  final String gambar;
  final String deskripi;
  final double harga;
  final String promo;
  final int stok;

  const Barang({
    required this.id,
    required this.nama,
    required this.gambar,
    required this.deskripi,
    required this.harga,
    required this.promo,
    required this.stok,
  });
}

final List<Barang> dataBarang = [
  const Barang(
      id: 1,
      nama: 'SAMSUNG Galaxy A16 5G',
      gambar:
          'https://static.bmdstatic.com/pk/product/SAMSUNG-Galaxy-S23-Ultra-12GB256GB--Lavender-5d00476b62244009b1d6189ab51dd20c_large.jpg',
      deskripi: 'Chipset :Snapdragon 8 Gen 2 (4nm),'
          'Kamera Belakang : 200 MP + 12 MP + 10 MP + 10 MP, Kamera Depan : 12 MP,'
          'Ukuran Layar : 6.8 Inch QHD+ AMOLED,'
          'Baterai : 5000 mAh',
      harga: 17199000,
      promo: 'Diskon 10%',
      stok: 10),
  const Barang(
      id: 2,
      nama: 'SAMSUNG Galaxy Tab A9',
      gambar:
          'https://static.bmdstatic.com/pk/product/SAMSUNG-Galaxy-Tab-A9-4GB64GB--Graphite-bf8aa600aa4349bb99af1ab6f3401339_large.jpg',
      deskripi: 'Processor: Mediatek MT8781V/CA Helio G99 (6nm),'
          'Kamera Belakang: 8 MP, Kamera Depan: 2 MP,'
          'Ukuran Layar: 8.7 Inch WUXGA,'
          'Baterai: 5100 mAh, Jaringan: LTE',
      harga: 2299000,
      promo: 'Gratis Ongkir',
      stok: 12),
  const Barang(
      id: 3,
      nama: 'LENOVO IdeaPad IP330S-14IKB ',
      gambar:
          'https://static.bmdstatic.com/pk/product/LENOVO-IdeaPad-IP330S14IKB-Core-i58250U-8GB-1TB-HDD-Win-10-Home-81F4016KID--Mid-Night-Blue-ad81dda6acb44258a41c431586679246_large.jpg',
      deskripi: 'Processor: Intel Core i5-8250U,'
          'RAM: 4GB DDR4 + 4GB DDR4 Onboard, HDD: 1TB, 16GB Optane,'
          'VGA: AMD Radeon 540 2GB,'
          'Konektivitas: Wifi + Bluetooth',
      harga: 12108500,
      promo: 'Diskon 5%',
      stok: 7),
  const Barang(
      id: 4,
      nama: 'LENOVO IdeaCentre AIO 3 22IAP7',
      gambar:
          'https://static.bmdstatic.com/pk/product/LENOVO-IdeaCentre-AIO-3-22IAP7-F0GG002UID--Black-6c41e83308604e5ea8166019de296a5b_large.jpg',
      deskripi: 'Processor: Intel Core i5-12450H,'
          'RAM: 1x 8GB SO-DIMM DDR4-3200, Storage: 512GB M.2 2280 NVMe SSD,'
          'VGA: Intel Iris Xe Graphics, Ukuran Layar: 21.5 inch FHD 250nits Anti-glare,'
          'Sistem Operasi: Windows 11 Home + Office Home and Student 2021',
      harga: 10199000,
      promo: 'Gratis Ongkir',
      stok: 10),
  const Barang(
      id: 5,
      nama: 'SONY FE 24-240mm F3.5-6.3 OSS Lens SEL24240',
      gambar:
          'https://static.bmdstatic.com/pk/product/SONY-FE-24240mm-F3-5b091c184c1a4a11825098a4cc4f3860_large.jpg',
      deskripi: 'Mirrorless Lens,'
          '24-240mm F3.5-6.3,'
          'Filter diameter 72mm,'
          'E-Mount Lens/Full-Frame Format,'
          'Unit Utama',
      harga: 12649000,
      promo: 'Diskon 10%',
      stok: 15),
  const Barang(
      id: 6,
      nama: 'APPLE MacBook Air 13.6 Inch',
      gambar:
          'https://static.bmdstatic.com/pk/product/APPLE-MacBook-Air-13-c63c06f4fe3a4af798b6974ec5c34179_large.jpg',
      deskripi:
          'Processor: Apple M2 chip with 8-core CPU and 10-core GPU | 16-Core Neural Engine,'
          'Memory: 8GB unified, SSD: 512GB,'
          'Ukuran Layar: 13.6 inch Liquid Retina Display, Force Touch Trackpad, Touch ID,'
          'Konektifitas: Wifi + Bluetooth',
      harga: 25199000,
      promo: 'Gratis Ongkir',
      stok: 30)
];
