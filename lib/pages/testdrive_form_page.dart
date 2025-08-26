import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/car.dart';
import '../models/dealer.dart';
import '../models/guest.dart';
import '../models/testdrive.dart';
import '../provider/testdrive_provider.dart';
import './testdrive_success_page.dart';

class TestDriveFormPage extends StatefulWidget {
  const TestDriveFormPage({super.key});

  @override
  State<TestDriveFormPage> createState() => _TestDriveFormPageState();
}

class _TestDriveFormPageState extends State<TestDriveFormPage> {
  final _formKey = GlobalKey<FormState>();

  Car? selectedCar;
  String? selectedColor;
  Dealer? selectedDealer;

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    // FIX: panggil fetchCars setelah frame pertama selesai
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TestDriveProvider>(context, listen: false).fetchCars();
    });
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null) {
        setState(() {
          selectedDate = DateTime(
            picked.year,
            picked.month,
            picked.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TestDriveProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Pengajuan Test Drive"),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.red.shade900,
              Colors.black,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: provider.isLoading
            ? const Center(child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ))
            : Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // Dropdown Mobil
                    DropdownButtonFormField<Car>(
                      decoration: InputDecoration(
                        labelText: "Pilih Model",
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                      ),
                      dropdownColor: Colors.red.shade900,
                      style: const TextStyle(color: Colors.white),
                      value: selectedCar,
                      items: provider.cars
                          .map((c) => DropdownMenuItem(
                                value: c,
                                child: Text("${c.model} - ${c.year}"),
                              ))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedCar = val;
                          selectedColor = null;
                          selectedDealer = null;
                        });
                        if (val != null && val.carId != null) {
                          provider.fetchDealers(val.carId!);
                        }
                      },
                      validator: (val) =>
                          val == null ? "Wajib pilih model" : null,
                    ),

                    // Dropdown Warna
                    // if (selectedCar != null &&
                    //     (selectedCar!.color != null &&
                    //         selectedCar!.color!.isNotEmpty))
                    //   DropdownButtonFormField<String>(
                    //     decoration:
                    //         const InputDecoration(labelText: "Pilih Warna"),
                    //     value: selectedColor,
                    //     items: [
                    //       DropdownMenuItem(
                    //         value: selectedCar!.color!,
                    //         child: Text(selectedCar!.color ?? "-"),
                    //       )
                    //     ],
                    //     onChanged: (val) =>
                    //         setState(() => selectedColor = val),
                    //     validator: (val) =>
                    //         val == null ? "Wajib pilih warna" : null,
                    //   ),

                    // Dropdown Dealer
                    if (provider.isDealerLoading)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (provider.dealers.isNotEmpty)
                      DropdownButtonFormField<Dealer?>(
                        decoration: InputDecoration(
                          labelText: "Pilih Dealer",
                          labelStyle: const TextStyle(color: Colors.white70),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.1),
                        ),
                        dropdownColor: Colors.red.shade900,
                        style: const TextStyle(color: Colors.white),
                        hint: const Text("Pilih dealer", style: TextStyle(color: Colors.white70)),
                        value: selectedDealer,
                        items: provider.dealers
                            .map((dealer) => DropdownMenuItem<Dealer?>(
                                  value: dealer,
                                  child: Text(dealer.dealerName ?? "Unknown Dealer"),
                                ))
                            .toList(),
                        onChanged: (newValue) {
                          setState(() {
                            selectedDealer = newValue;
                            if (newValue != null) {
                              debugPrint("Selected dealer: ${newValue.dealerName} (${newValue.dealerId})");
                            }
                          });
                        },
                        validator: (val) =>
                            val == null ? "Wajib pilih dealer" : null,
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          "Dealer tidak tersedia untuk mobil ini",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),

                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _nameController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Nama Lengkap",
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                      ),
                      validator: (val) =>
                          val!.isEmpty ? "Harus diisi" : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "No. HP",
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                      ),
                      validator: (val) =>
                          val!.isEmpty ? "Harus diisi" : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Email",
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                      ),
                      validator: (val) =>
                          val!.isEmpty ? "Harus diisi" : null,
                    ),

                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: ListTile(
                        title: Text(
                          selectedDate == null
                              ? "Pilih Tanggal & Jam Test Drive"
                              : DateFormat("yyyy-MM-dd HH:mm").format(selectedDate!),
                          style: TextStyle(
                            color: selectedDate == null ? Colors.white70 : Colors.white,
                          ),
                        ),
                        trailing: Icon(Icons.calendar_today, color: Colors.white),
                        onTap: () => _pickDate(context),
                      ),
                    ),
                    if (selectedDate == null)
                      const Padding(
                        padding: EdgeInsets.only(left: 12),
                        child: Text("Harus pilih tanggal",
                            style:
                                TextStyle(color: Colors.red, fontSize: 12)),
                      ),

                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _notesController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Catatan (opsional)",
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                      ),
                    ),

                    const SizedBox(height: 24),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: LinearGradient(
                          colors: [
                            Colors.red.shade900,
                            Colors.red.shade700,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.shade900.withOpacity(0.5),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate() &&
                            selectedDate != null) {
                          // 1. Simpan Guest
                          final guest = Guest(
                            guestId: 0,
                            fullName: _nameController.text,
                            phone: _phoneController.text,
                            email: _emailController.text,
                            notes: _notesController.text,
                          );
                          await provider.registerGuest(guest);

                          // 🔒 Validasi dealer
                          if (selectedDealer == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Silakan pilih dealer terlebih dahulu")),
                            );
                            return;
                          }

                          // 🔒 Validasi guest
                          if (provider.guest == null ||
                              provider.guest!.guestId == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Gagal menyimpan data guest")),
                            );
                            return;
                          }

                          // 2. Simpan TestDrive
                          final td = TestDrive(
                            dealerId: selectedDealer!.dealerId,
                            guestId: provider.guest!.guestId!,
                            scheduledAt: selectedDate!,
                            feedback: _notesController.text,
                          );
                          await provider.submitTestDrive(td);

                          if (context.mounted) {
                            // Generate booking code (format: TD-YYYYMMDD-XXXX)
                            final now = DateTime.now();
                            final bookingCode = 'TD-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${td.guestId.toString().padLeft(4, '0')}';

                            // Navigate to success page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TestDriveSuccessPage(
                                  bookingCode: bookingCode,
                                  scheduledDate: td.scheduledAt,
                                  dealerName: selectedDealer?.dealerName ?? 'Unknown Dealer',
                                  carModel: selectedCar?.model ?? 'Unknown Model',
                                ),
                              ),
                            );
                          }
                        }
                      },
                      child: const Text(
                        "Kirim Pengajuan",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
  }
}


