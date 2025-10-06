import 'package:flutter/material.dart';

class DetailPembayaranPage extends StatelessWidget {
  const DetailPembayaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text(
          'Detail Pembayaran',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          // Header dengan 3 kolom
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey[300]!),
              ),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'KOMPONEN',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'TERBAYAR',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'SISA',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // List Pembayaran
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              children: [
                const _PaymentItem(
                  komponen: 'Uang Bangunan',
                  nominal: 'Rp. 3.000.000',
                  terbayar: 3000000,
                  sisa: 0,
                ),
                Divider(color: Colors.grey[200], height: 32),
                
                const _PaymentItem(
                  komponen: 'Biaya SKS',
                  nominal: 'Rp. 3.000.000',
                  terbayar: 3000000,
                  sisa: 0,
                ),
                Divider(color: Colors.grey[200], height: 32),
                
                const _PaymentItem(
                  komponen: 'Uang Bangunan',
                  nominal: 'Rp.100.000',
                  terbayar: 100000,
                  sisa: 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Widget untuk Payment Item
class _PaymentItem extends StatelessWidget {
  final String komponen;
  final String nominal;
  final int terbayar;
  final int sisa;

  const _PaymentItem({
    Key? key,
    required this.komponen,
    required this.nominal,
    required this.terbayar,
    required this.sisa,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Komponen
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                komponen,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                nominal,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        
        // Terbayar
        Expanded(
          flex: 2,
          child: Text(
            _formatCurrency(terbayar),
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4CAF50), // Green
            ),
          ),
        ),
        
        // Sisa
        Expanded(
          flex: 1,
          child: Text(
            sisa.toString(),
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE53935), // Red
            ),
          ),
        ),
      ],
    );
  }

  String _formatCurrency(int amount) {
    return amount.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }
}