// ignore_for_file: no_logic_in_create_state, avoid_print

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _barcodeController = TextEditingController();
  final FocusNode _barcodeFocusNode = FocusNode();
  String _scanResult = "Belum ada data";

  @override
  void initState() {
    super.initState();
    // Anda bisa langsung request focus saat halaman dimuat
    // WidgetsBinding.instance.addPostFrameCallback((_) => _barcodeFocusNode.requestFocus());
  }

  @override
  void dispose() {
    _barcodeController.dispose();
    _barcodeFocusNode.dispose();
    super.dispose();
  }
  // ... Lanjutan di widget build

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Barcode Scanner Demo")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hasil Pindai Terakhir:',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 16),
              Text(
                _scanResult,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),

              // TextField untuk menangkap input dari scanner
              TextField(
                controller: _barcodeController,
                focusNode: _barcodeFocusNode,
                autofocus: true, // Langsung fokus saat widget dibuat
                onSubmitted: (String value) {
                  // Ini akan terpanggil saat scanner menekan "Enter"
                  setState(() {
                    _scanResult = value;
                  });

                  // Kosongkan textfield dan minta fokus lagi agar siap untuk scan berikutnya
                  _barcodeController.clear();
                  _barcodeFocusNode.requestFocus();

                  // Di sini Anda bisa melakukan apa saja dengan 'value'
                  // Misalnya, memanggil API, mencari data di database, dll.
                  print("Barcode yang didapat: $value");
                },
                decoration: InputDecoration(
                  labelText: 'Pindai Barcode di sini',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Tombol untuk memastikan focus kembali ke TextField
                  _barcodeFocusNode.requestFocus();
                },
                child: Text('Fokuskan Kembali ke Scanner'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
