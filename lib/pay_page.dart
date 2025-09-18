import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticket_app/bukti_pembayaran.dart';

class PayPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;

  const PayPage({
    super.key,
    this.title = "",
    this.subtitle = "",
    this.price = "",
  });

 // Fungsi untuk menampilkan dialog
void _showCustomDialog(BuildContext context, String metode) {
  if (metode == "Tunai (Cash)") {
    // 🔹 Pop-up khusus Tunai
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Pembayaran Tunai",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue[800],
                        )),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Image.asset("assets/images/tunai.png", height: 120),
                const SizedBox(height: 15),
                Text("Pembayaran Tunai",
                    style: GoogleFonts.poppins(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  "Jika pembayaran telah diterima, klik button konfirmasi pembayaran untuk menyelesaikan transaksi",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text("Konfirmasi Pembayaran",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  } else if (metode == "Kartu Kredit") {
    // 🔹 Pop-up khusus Kartu Kredit
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Pembayaran Kartu Kredit",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[800])),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Image.asset("assets/images/kredit.png", height: 120),
                const SizedBox(height: 15),
                // Nomor kartu dummy
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("8810 7766 1234 9876",
                          style: GoogleFonts.poppins(fontSize: 15)),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.copy, size: 10),
                        label: Text("Salin",
                            style: GoogleFonts.poppins(
                                fontSize: 11, fontWeight: FontWeight.w500)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "Pastikan nominal dan tujuan pembayaran sudah benar sebelum melanjutkan.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text("Konfirmasi Pembayaran",
                      style: GoogleFonts.poppins(color: Colors.white)),
                )
              ],
            ),
          ),
        );
      },
    );
  } else if (metode == "QRIS / QR Pay") {
    // 🔹 Pop-up khusus QRIS
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Pembayaran QRIS",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[800])),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Image.asset("assets/images/Vector.png", height: 160),
                const SizedBox(height: 15),
                Text("Scan QR untuk Membayar",
                    style: GoogleFonts.poppins(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  "Gunakan aplikasi e-wallet atau mobile banking untuk scan QR di atas dan selesaikan pembayaran",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text("Konfirmasi Pembayaran",
                      style: GoogleFonts.poppins(color: Colors.white)),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder:(context) => const BuktiPembayaran())),
        ),
        title: Text(
          "Pembayaran",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Info Tagihan
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.receipt_long,
                          color: Colors.blue,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Total Tagihan",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    price,
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Nama Pesanan",
                          style: GoogleFonts.poppins(
                              fontSize: 10, color: Colors.grey[600])),
                      Text("$title - $subtitle",
                          style: GoogleFonts.poppins(
                              fontSize: 10, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Tanggal",
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: Colors.grey[600])),
                      Text("22 Mei 2025",
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Pilih Metode Pembayaran
            Text(
              "Pilih Metode Pembayaran",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),

            GestureDetector(
              onTap: () => _showCustomDialog(context, "Tunai (Cash)"),
              child: _buildPaymentMethod(
                icon: Icons.money,
                color: Colors.green,
                title: "Tunai (Cash)",
              ),
            ),
            const SizedBox(height: 10),

            GestureDetector(
              onTap: () => _showCustomDialog(context, "Kartu Kredit"),
              child: _buildPaymentMethod(
                icon: Icons.credit_card,
                color: Colors.purple,
                title: "Kartu Kredit",
              ),
            ),
            const SizedBox(height: 10),

            GestureDetector(
              onTap: () => _showCustomDialog(context, "QRIS / QR Pay"),
              child: _buildPaymentMethod(
                icon: Icons.qr_code,
                color: Colors.blue,
                title: "QRIS / QR Pay",
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Bagian tambahan "Punya pertanyaan?"
            Text(
              "Punya pertanyaan?",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.help_outline, color: Colors.blue[700], size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Hubungi Admin untuk bantuan pembayaran.",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk kartu metode pembayaran
  Widget _buildPaymentMethod({
    required IconData icon,
    required Color color,
    required String title,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.poppins(fontSize: 15),
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}