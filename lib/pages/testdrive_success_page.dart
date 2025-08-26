import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TestDriveSuccessPage extends StatelessWidget {
  final String bookingCode;
  final DateTime scheduledDate;
  final String dealerName;
  final String carModel;

  const TestDriveSuccessPage({
    super.key,
    required this.bookingCode,
    required this.scheduledDate,
    required this.dealerName,
    required this.carModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Pengajuan Berhasil'),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Hilangkan tombol back
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Success Icon
            Icon(
              Icons.check_circle,
              size: 100,
              color: Colors.green.shade600,
            ),
            const SizedBox(height: 20),

            // Success Message
            const Text(
              'Test Drive Berhasil Diajukan!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Terima kasih telah mengajukan test drive. Berikut detail booking Anda:',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Booking Details Card
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildDetailRow(
                      'Kode Booking',
                      bookingCode,
                      showCopy: true,
                    ),
                    const Divider(),
                    _buildDetailRow(
                      'Tanggal',
                      '${scheduledDate.day}/${scheduledDate.month}/${scheduledDate.year}',
                    ),
                    const Divider(),
                    _buildDetailRow(
                      'Waktu',
                      '${scheduledDate.hour}:${scheduledDate.minute.toString().padLeft(2, '0')}',
                    ),
                    const Divider(),
                    _buildDetailRow('Dealer', dealerName),
                    const Divider(),
                    _buildDetailRow('Model', carModel),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Instructions
            const Text(
              'Instruksi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildInstructionItem(
              '1',
              'Simpan kode booking Anda',
            ),
            _buildInstructionItem(
              '2',
              'Datang ke dealer pada waktu yang telah ditentukan',
            ),
            _buildInstructionItem(
              '3',
              'Tunjukkan kode booking kepada staff dealer',
            ),
            const SizedBox(height: 32),

            // Back to Home Button
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Kembali ke Beranda',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool showCopy = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (showCopy) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                  },
                  child: const Icon(Icons.copy, size: 20),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionItem(String number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.red.shade900,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
