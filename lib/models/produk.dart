class ProdukModel{
  final String id;
  final String namaProduk;
  final double harga;
  final String kodeKategori;
  final String beratBersih;
  final String tanggalKadaluarsa;
  final String deskripsiPanjang;
  final String image;

  ProdukModel({
    required this.id,
    required this.namaProduk,
    required this.harga,
    required this.kodeKategori,
    required this.beratBersih,
    required this.tanggalKadaluarsa,
    required this.deskripsiPanjang,
    this.image = ' ',
  });
  
}