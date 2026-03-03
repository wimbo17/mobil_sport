import 'package:flutter/material.dart';
import 'models/car_model.dart';

class AddCarPage extends StatefulWidget {
  final Function(Car) onAdd;

  const AddCarPage({super.key, required this.onAdd});

  @override
  State<AddCarPage> createState() => _AddCarPageState();
}

class _AddCarPageState extends State<AddCarPage> {
  final name = TextEditingController();
  final price = TextEditingController();
  final description = TextEditingController();
  final year = TextEditingController();
  final image = TextEditingController();

  void save() {
    if (name.text.isEmpty ||
        price.text.isEmpty ||
        description.text.isEmpty ||
        year.text.isEmpty ||
        image.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua field harus diisi")),
      );
      return;
    }

    final newCar = Car(
      name: name.text,
      image: image.text,
      price: price.text,
      description: description.text,
      year: year.text,
    );

    widget.onAdd(newCar);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Mobil Sport")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Nama Mobil")),
            const SizedBox(height: 15),
            TextField(controller: price, decoration: const InputDecoration(labelText: "Harga")),
            const SizedBox(height: 15),
            TextField(controller: year, decoration: const InputDecoration(labelText: "Tahun")),
            const SizedBox(height: 15),
            TextField(controller: description, decoration: const InputDecoration(labelText: "Deskripsi")),
            const SizedBox(height: 15),
            TextField(
              controller: image,
              decoration: const InputDecoration(
                labelText: "URL Foto Mobil",
                hintText: "Masukkan link gambar dari internet",
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: save,
              child: const Text("SIMPAN"),
            ),
          ],
        ),
      ),
    );
  }
}