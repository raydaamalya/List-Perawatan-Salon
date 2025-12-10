// Flutter app: Aplikasi List Perawatan Salon
// File: main.dart
// Bahasa: Indonesia
// Deskripsi: Aplikasi sederhana dengan 3 tampilan yang saling terhubung menggunakan routing bernama.
// Tampilan: 1) Login  2) List (daftar layanan salon)  3) Detail (detail layanan)
// Cara pakai: jalankan `flutter run` pada project Flutter dan ganti file lib/main.dart dengan file ini.

import 'package:flutter/material.dart';

void main() {
  runApp(SalonApp());
}

class SalonApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salon Perawatan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Named routes
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/list': (context) => ListPage(),
        // '/detail' will be handled with onGenerateRoute to allow arguments
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final args = settings.arguments as Service;
          return MaterialPageRoute(
            builder: (context) => DetailPage(service: args),
          );
        }
        return null;
      },
    );
  }
}

// ===== Model sederhana untuk layanan salon =====
class Service {
  final String id;
  final String name;
  final String description;
  final double price;
  final Duration duration;

  Service({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
  });
}

// Contoh data statis
final List<Service> demoServices = [
  Service(
    id: 's1',
    name: 'Potong Rambut Dewasa',
    description: 'Potong rambut sesuai model, termasuk styling ringan.',
    price: 50000,
    duration: Duration(minutes: 30),
  ),
  Service(
    id: 's2',
    name: 'Potong Rambut Anak',
    description: 'Potong rambut khusus anak-anak dengan pendekatan ramah anak.',
    price: 40000,
    duration: Duration(minutes: 25),
  ),
  Service(
    id: 's3',
    name: 'Creambath',
    description: 'Perawatan rambut dengan pijat kepala dan masker nutrisi.',
    price: 80000,
    duration: Duration(minutes: 45),
  ),
  Service(
    id: 's4',
    name: 'Cat Rambut (Highlight)',
    description: 'Pewarnaan rambut dengan teknik highlight untuk efek natural.',
    price: 200000,
    duration: Duration(hours: 2),
  ),
  Service(
    id: 's5',
    name: 'Manicure & Pedicure',
    description: 'Perawatan tangan dan kaki, potong kuku, pembersihan, dan perawatan kutikula.',
    price: 120000,
    duration: Duration(minutes: 60),
  ),
];

// ===== Halaman Login =====
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    // Simulasi proses login singkat (misal cek non-empty)
    await Future.delayed(Duration(milliseconds: 600));

    setState(() {
      _isLoading = false;
    });

    // Jika berhasil arahkan ke halaman list
    Navigator.pushReplacementNamed(context, '/list');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Salon'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.content_cut, size: 80, color: Colors.pinkAccent),
                  SizedBox(height: 12),
                  Text('Selamat datang di Salon App', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: 'Username',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Email harus diisi';
                      
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Password harus diisi';
                      if (value.length < 4) return 'Password minimal 4 karakter';
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      child: _isLoading ? SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : Text('Login'),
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

// ===== Halaman List (daftar layanan) =====
class ListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Perawatan Salon'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              // Kembali ke login (menghapus history)
              Navigator.pushReplacementNamed(context, '/');
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: demoServices.length,
        itemBuilder: (context, index) {
          final s = demoServices[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text(s.name[0])),
              title: Text(s.name),
              subtitle: Text('${s.duration.inMinutes} menit • Rp ${s.price.toStringAsFixed(0)}'),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, '/detail', arguments: s);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        tooltip: 'Tambah layanan (contoh)',
        onPressed: () {
          // Contoh menambah layanan: hanya tunjukkan snackbar
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fitur tambah belum diimplementasi')));
        },
      ),
    );
  }
}

// ===== Halaman Detail =====
class DetailPage extends StatelessWidget {
  final Service service;
  DetailPage({required this.service});

  String _formatDuration(Duration d) {
    if (d.inHours >= 1) {
      final hours = d.inHours;
      final mins = d.inMinutes.remainder(60);
      return '${hours} jam ${mins} menit';
    }
    return '${d.inMinutes} menit';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Layanan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  child: Text(service.name[0], style: TextStyle(fontSize: 28)),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(service.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Durasi: ${_formatDuration(service.duration)}'),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 16),
            Text('Deskripsi', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Text(service.description),
            SizedBox(height: 16),
            Text('Harga', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Text('Rp ${service.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 18)),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Contoh aksi: booking (belum nyata)
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text('Booking'),
                      content: Text('Anda ingin mem-booking ${service.name}?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Batal')),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booking berhasil (simulasi)')));
                          },
                          child: Text('Ya'),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icon(Icons.calendar_today),
                label: Text('Booking'),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Kembali ke daftar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
