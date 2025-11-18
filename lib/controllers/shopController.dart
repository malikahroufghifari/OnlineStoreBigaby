import 'package:flutter/material.dart';
import 'package:kuker_bigaby_sweety/models/akun.dart';
import 'package:kuker_bigaby_sweety/models/kategori.dart';
import 'package:kuker_bigaby_sweety/models/produk.dart';

class Shopcontroller extends ChangeNotifier {
  String userName = 'Malikah';

  double saldo = 120000;
  int points = 12000;
  int voucher = 2;
  int stamps = 3;

  final userProfile = Profile(
    nama: 'Amalia Ramadhanty',
    email: 'amalia@gmail.com',
    nomorTelepon: '08123456789',
    alamat: 'Jalan Danau Ranau, Malang',
    avatar: '',
  );

  final List<KategoriModel> kategoriKategori = [
    KategoriModel(id: '01', namaKue: 'Nastar'),
    KategoriModel(id: '02', namaKue: 'Kastengel'),
    KategoriModel(id: '03', namaKue: 'Putri Salju'),
    KategoriModel(id: '04', namaKue: 'Klepon'),
    KategoriModel(id: '05', namaKue: 'Brown Sugar'),
  ];

  final List<ProdukModel> produkProduk = [
    ProdukModel(
      id: '01',
      namaProduk: 'Nastar',
      harga: 165.000,
      kodeKategori: 'Lebaran Series',
      beratBersih: '400gr',
      tanggalKadaluarsa: '31 Desember 2025',
      deskripsiPanjang:
          'Nastar Premium 400 gram ini menghadirkan perpaduan sempurna antara kelembutan adonan buttery dan manis segarnya selai nanas asli yang dimasak perlahan, menghasilkan rasa klasik yang lumer di mulut dan selalu dirindukan. Dikemas rapi dalam toples plastik bening bersegel dengan berat bersih 400 gram, nastar ini aman selama pengiriman dan tetap terjaga kerenyahannya. Simpan di tempat sejuk dan kering, hindari paparan sinar matahari langsung, serta pastikan toples tertutup rapat setelah dibuka agar nastar tetap renyah dan wangi. Cocok disajikan sebagai camilan istimewa, hantaran, atau pelengkap momen bersama keluarga. Produk ini memiliki tanggal kedaluwarsa hingga 31 Desember 2025.',
    ),
    ProdukModel(
      id: '02',
      namaProduk: 'Kastengel',
      harga: 165.000,
      kodeKategori: 'Lebaran Series',
      beratBersih: '400gr',
      tanggalKadaluarsa: '31 Desember 2025',
      deskripsiPanjang:
          'Kastengel Premium 400 gram ini menghadirkan cita rasa gurih dan lezat dari keju edam serta cheddar pilihan yang dipanggang hingga berwarna keemasan, menghasilkan tekstur renyah di luar dan lembut di dalam. Setiap potongannya memberikan aroma keju yang kuat dan rasa asin gurih yang pas di lidah, cocok untuk menemani waktu santai bersama teh atau kopi. Dikemas rapi dalam toples plastik bening bersegel dengan berat bersih 400 gram, kastengel ini aman selama pengiriman dan menjaga kerenyahan tetap terjaga. Simpan di tempat sejuk dan kering, jauhkan dari paparan sinar matahari langsung, serta tutup rapat setelah dibuka agar kelezatannya tetap maksimal. Produk ini memiliki tanggal kedaluwarsa hingga 31 Desember 2025.',
    ),
    ProdukModel(
      id: '03',
      namaProduk: 'Putri Salju',
      harga: 145.000,
      kodeKategori: 'Lebaran Series',
      beratBersih: '400gr',
      tanggalKadaluarsa: '31 Desember 2025',
      deskripsiPanjang:
          'Putri Salju Premium 400 gram ini memanjakan lidah dengan tekstur lembut dan lumer yang berpadu dengan taburan gula halus manis seperti salju di setiap gigitannya. Terbuat dari bahan berkualitas seperti mentega pilihan dan kacang mede yang memberikan rasa gurih serta aroma yang khas, kue ini menjadi camilan sempurna untuk momen istimewa maupun hari-hari biasa. Dikemas dalam toples plastik bening bersegel dengan berat bersih 400 gram, Putri Salju tetap aman selama pengiriman dan terjaga kesegarannya. Simpan di tempat sejuk dan kering, hindari sinar matahari langsung, serta pastikan toples tertutup rapat setelah dibuka agar tekstur dan rasa tetap nikmat. Produk ini memiliki tanggal kedaluwarsa hingga 31 Desember 2025.',
    ),
    ProdukModel(
      id: '04',
      namaProduk: 'Klepon',
      harga: 150.000,
      kodeKategori: 'Lebaran Series',
      beratBersih: '400gr',
      tanggalKadaluarsa: '31 Desember 2025',
      deskripsiPanjang:
          'Putri Salju Premium 400 gram ini memanjakan lidah dengan tekstur lembut dan lumer yang berpadu dengan taburan gula halus manis seperti salju di setiap gigitannya. Terbuat dari bahan berkualitas seperti mentega pilihan dan kacang mede yang memberikan rasa gurih serta aroma yang khas, kue ini menjadi camilan sempurna untuk momen istimewa maupun hari-hari biasa. Dikemas dalam toples plastik bening bersegel dengan berat bersih 400 gram, Putri Salju tetap aman selama pengiriman dan terjaga kesegarannya. Simpan di tempat sejuk dan kering, hindari sinar matahari langsung, serta pastikan toples tertutup rapat setelah dibuka agar tekstur dan rasa tetap nikmat. Produk ini memiliki tanggal kedaluwarsa hingga 31 Desember 2025.',
    ),
    ProdukModel(
      id: '05',
      namaProduk: 'Brown Sugar',
      harga: 160.000,
      kodeKategori: 'Lebaran Series',
      beratBersih: '400gr',
      tanggalKadaluarsa: '31 Desember 2025',
      deskripsiPanjang:
          'Kukis Brown Sugar Premium 400 gram ini menawarkan sensasi manis gurih dengan aroma karamel khas gula aren yang dipadukan sempurna dengan mentega lembut dan choco chip berkualitas. Teksturnya renyah di luar namun tetap lembut di dalam, memberikan pengalaman rasa yang kaya dan memanjakan setiap gigitan. Dibuat dari bahan pilihan tanpa pengawet, kukis ini cocok dinikmati bersama kopi, teh, atau sebagai camilan manis di berbagai suasana. Dikemas dalam toples plastik bening bersegel dengan berat bersih 400 gram, kukis tetap aman selama pengiriman dan terjaga kerenyahannya. Simpan di tempat sejuk dan kering, hindari paparan sinar matahari langsung, serta tutup rapat setelah dibuka agar tetap renyah dan wangi. Produk ini memiliki tanggal kedaluwarsa hingga 31 Desember 2025.',
    ),
  ];
}
