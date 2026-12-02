import 'package:flutter/material.dart';
import 'package:flutter_pas/controller/detail_makanan_controller.dart';
import 'package:flutter_pas/controller/list_makanan_controller.dart';
import 'package:get/get.dart';

class DetailMakananPage extends StatelessWidget {
  DetailMakananPage({super.key});

  final controller = Get.put(DetailMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),

      appBar: AppBar(
        title: const Text(
          "Transaksi Pembelian",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 25, 104, 202),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Gambar makanan
            Image.network(
              controller.gambarMakanan,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Text("Gambar tidak bisa dimuat"),
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            // Informasi makanan
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      controller.namaMakanan,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      ListMakanan.formatRupiah(
                        controller.hargaMakanan,
                      ),
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Deskripsi",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 51, 226, 183),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(controller.deskripsiMakanan),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Jumlah makanan
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Jumlah Makanan",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          IconButton(
                            onPressed: controller.kurangJumlah,
                            icon: const Icon(
                              Icons.remove_circle,
                              color: Colors.red,
                              size: 35,
                            ),
                          ),

                          const SizedBox(width: 20),

                          Text(
                            "${controller.jumlah.value}",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(width: 20),

                          IconButton(
                            onPressed: controller.tambahJumlah,
                            icon: const Icon(
                              Icons.add_circle,
                              color: Colors.green,
                              size: 35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Rincian pembayaran
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Rincian Pembayaran",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Subtotal
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Subtotal"),
                          Text(
                            ListMakanan.formatRupiah(
                              controller.subtotal,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Diskon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Diskon 10%"),
                          Text(
                            "- ${ListMakanan.formatRupiah(controller.diskon)}",
                            style: const TextStyle(
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Pajak
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Pajak 5%"),
                          Text(
                            ListMakanan.formatRupiah(
                              controller.pajak,
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 25),

                      // Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Pembayaran",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            ListMakanan.formatRupiah(
                              controller.total,
                            ),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol beli
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  controller.beliProduk();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: const Text(
                  "Beli Sekarang",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}