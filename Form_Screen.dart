import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  _FormScreenState createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  String? _nomorPolisi;
  int? _kilometer;
  String? _kondisiExterior;
  String? _kondisiMesin;
  String? _kendaraanPindah;
  String? _catatanTambahan;

  File? _image;

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Inspeksi Kendaraan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nomor Polisi'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harap masukkan nomor polisi, Contoh : B 1234 ABC';
                  }
                  return null;
                },
                onSaved: (value) {
                  _nomorPolisi = value;
                },
              ),

               const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Kondisi Exterior',
                ),
                items: const [
                  DropdownMenuItem(value: 'Baik', child: Text('Baik')),
                  DropdownMenuItem(
                    value: 'Lecet Ringan',
                    child: Text('Lecet Ringan'),
                  ),
                  DropdownMenuItem(value: 'Rusak', child: Text('Rusak')),
                  DropdownMenuItem(
                    value: 'Sangat Rusak',
                    child: Text('Sangat Rusak'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _kondisiExterior = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harap pilih kondisi exterior';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Kondisi Mesin'),
                items: const [
                  DropdownMenuItem(
                    value: 'Hidup Normal',
                    child: Text('Hidup Normal'),
                  ),
                  DropdownMenuItem(
                    value: 'Hidup Tidak Normal',
                    child: Text('Hidup Tidak Normal'),
                  ),
                  DropdownMenuItem(value: 'Mati', child: Text('Mati')),
                ],
                onChanged: (value) {
                  setState(() {
                    _kondisiMesin = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harap pilih kondisi mesin';
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Kilometer Saat Ini'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harap masukkan kilometer, Contoh : 10000';
                  }
                  return null;
                },
                onSaved: (value) {
                  _kilometer = value as int?;
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Kendaraan Bisa Dipindahkan',
                ),
                items: const [
                  DropdownMenuItem(value: 'Ya', child: Text('Ya')),
                  DropdownMenuItem(value: 'Tidak', child: Text('Tidak')),
                ],
                onChanged: (value) {
                  setState(() {
                    _kendaraanPindah = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harap pilih apakah kendaraan bisa dipindahkan';
                  }
                  return null;
                },
              ),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (Opsional)',
                ),
                onSaved: (value) {
                  _catatanTambahan = value;
                },
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _pickImage,
                child: const Text('Pilih Foto'),
              ),
              if (_image != null) Image.file(_image!, height: 200),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    // Here you can handle the form submission, e.g., save to database or navigate to another screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data berhasil disimpan')),
                    );
                  }
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
