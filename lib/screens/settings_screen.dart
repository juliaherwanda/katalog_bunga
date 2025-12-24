import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/flower_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          // Profile Section
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.pink.shade100,
                  child: const Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Katalog Bunga',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Version 1.0.0',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Theme Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'TAMPILAN',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return SwitchListTile(
                title: const Text('Mode Gelap'),
                subtitle: const Text('Aktifkan tema gelap'),
                secondary: Icon(
                  themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                ),
                value: themeProvider.isDarkMode,
                onChanged: (value) {
                  themeProvider.toggleTheme();
                },
              );
            },
          ),

          const Divider(),

          // Statistics Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'STATISTIK',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Consumer<FlowerProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.local_florist),
                    title: const Text('Total Bunga di Katalog'),
                    trailing: Text(
                      '${provider.flowers.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.favorite, color: Colors.red),
                    title: const Text('Bunga Favorit'),
                    trailing: Text(
                      '${provider.favorites.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.collections, color: Colors.blue),
                    title: const Text('Koleksi Pribadi'),
                    trailing: Text(
                      '${provider.myFlowers.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          const Divider(),

          // About Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'TENTANG',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Tentang Aplikasi'),
            subtitle: const Text('Informasi aplikasi'),
            onTap: () {
              _showAboutDialog(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Bantuan'),
            subtitle: const Text('Panduan penggunaan'),
            onTap: () {
              _showHelpDialog(context);
            },
          ),

          const SizedBox(height: 16),

          // Footer
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '© 2025 Katalog Bunga\nDibuat dengan ❤️ menggunakan Flutter',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tentang Aplikasi'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Katalog Bunga v1.0.0',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                'Aplikasi katalog bunga yang membantu Anda mengenal berbagai jenis bunga dengan informasi lengkap.',
              ),
              SizedBox(height: 16),
              Text('Fitur:'),
              Text('• Katalog bunga lengkap'),
              Text('• Simpan bunga favorit'),
              Text('• Kelola koleksi pribadi'),
              Text('• Mode gelap/terang'),
              Text('• Pencarian dan filter'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Panduan Penggunaan'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '1. Katalog',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Jelajahi berbagai jenis bunga yang tersedia.'),
              SizedBox(height: 12),
              Text(
                '2. Favorit',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Tap ikon hati untuk menyimpan bunga favorit Anda.'),
              SizedBox(height: 12),
              Text(
                '3. Koleksi Saya',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Tambah, edit, atau hapus koleksi bunga pribadi Anda.'),
              SizedBox(height: 12),
              Text(
                '4. Pengaturan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Ubah tema dan lihat statistik aplikasi.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }
}