import 'package:flutter/material.dart';
import 'package:flutter_pas/controller/list_makanan_controller.dart';
import 'package:get/get.dart';

class DetailMakananController extends GetxController {
  late String namaMakanan;
  late double hargaMakanan;
  late String deskripsiMakanan;
  late String gambarMakanan;

  var jumlah = 1.obs;

  // Status diskon
  bool isDiskon = true;

  // Persentase diskon
  double persentaseDiskon = 10.0;

  @override
  void onInit() {
    super.onInit();

    final arguments = Get.arguments;

    namaMakanan = arguments['namaMakanan'];
    hargaMakanan = (arguments['hargaMakanan'] as num).toDouble();
    deskripsiMakanan = arguments['deskripsiMakanan'];
    gambarMakanan = arguments['gambarMakanan'];
  }

  // Menghitung subtotal
  double get subtotal => hargaMakanan * jumlah.value;

  // Menghitung nominal diskon
  double get diskon {
    if (isDiskon) {
      return subtotal * persentaseDiskon / 100;
    }

    return 0.0;
  }

  // Harga setelah diskon
  double get hargaSetelahDiskon => subtotal - diskon;

  // Menghitung nominal pajak
  double get pajak =>
      ListMakanan.nominalPajak(hargaSetelahDiskon);

  // Menghitung total pembayaran
  double get total => hargaSetelahDiskon + pajak;

  void tambahJumlah() {
    jumlah.value++;
  }

  void kurangJumlah() {
    if (jumlah.value > 1) {
      jumlah.value--;
    }
  }

  // Konfirmasi pembelian
  void beliProduk() {
    Get.defaultDialog(
      title: "Конфирмащиа Кантина",
      content: Column(
        children: [
          Text("Nama Makanan: $namaMakanan"),

          const SizedBox(height: 10),

          Text(
            "Harga: ${ListMakanan.formatRupiah(hargaMakanan)}",
          ),

          Text("Jumlah: ${jumlah.value}"),

          const Divider(),

          Text(
            "Subtotal: ${ListMakanan.formatRupiah(subtotal)}",
          ),

          Text(
            "Diskon 10%: ${ListMakanan.formatRupiah(diskon)}",
          ),

          Text(
            "Pajak 5%: ${ListMakanan.formatRupiah(pajak)}",
          ),

          const Divider(),

          Text(
            "Total: ${ListMakanan.formatRupiah(total)}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.green,
            ),
          ),
        ],
      ),
      textConfirm: "Корошьо",
      onConfirm: () {
        Get.back();
      },
    );
  }
}