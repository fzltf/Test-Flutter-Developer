import 'dart:io';
import 'package:flutter/material.dart';
import 'package:form_inspeksi_kendaraan/Form_Screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Inspeksi Kendaraan'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                // Navigate to the form screen
                Navigator.push(context, 
                MaterialPageRoute(builder: (context) => const FormScreen()));
              },
              child: const Text('Isi Formulir'),
              
            ),
          ],
        ),
      ),
    );
  }
}