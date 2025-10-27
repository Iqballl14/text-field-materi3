import 'package:flutter/material.dart';

// 1. Titik masuk aplikasi (main function)
void main() {
  runApp(const MyApp());
}

// 2. Root widget yang berisi MaterialApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Mengatur tema terang agar tidak hitam
        brightness: Brightness.light,
      ),
      debugShowCheckedModeBanner: false,
      // Langsung arahkan ke halaman TextfieldPage
      home: const TextfieldPage(),
    );
  }
}

// 3. Halaman TextfieldPage Anda (sudah diperbaiki)
class TextfieldPage extends StatefulWidget {
  const TextfieldPage({super.key});

  @override
  State<TextfieldPage> createState() => _TextfieldPageState();
}

class _TextfieldPageState extends State<TextfieldPage> {
  // Variabel state untuk melacak visibilitas password
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TextField',
          style: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            // Menggunakan SingleChildScrollView agar tidak overflow
            // jika keyboard muncul di layar kecil
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter full name',
                    ),
                    maxLength: 50,
                  ),
                  const SizedBox(height: 16.0),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      hintText: 'Enter phone number',
                      filled: true,
                    ),
                    keyboardType: TextInputType.number,
                    maxLength: 13,
                  ),
                  const SizedBox(height: 16.0), // Tambahan SizedBox
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Enter email address',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email_rounded),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    maxLength: 50,
                  ),
                  const SizedBox(height: 16.0),
                  TextField(
                    // Gunakan variabel state (kebalikannya)
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter password',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.password_rounded),
                      suffixIcon: IconButton(
                        // Ubah icon berdasarkan state
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                        ),
                        // Gunakan setState untuk mengubah state
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                    maxLength: 20,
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
