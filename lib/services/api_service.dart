import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/flower.dart';

class ApiService {
  // API publik dengan data bunga (JSON dari GitHub)
  static const String baseUrl =
      'https://raw.githubusercontent.com/jikan-me/jikan-rest/master/public/data.json';

  // Mock data jika API gagal
  static List<Map<String, dynamic>> getMockFlowers() {
    return [
      {
        'id': 1,
        'name': 'Mawar',
        'scientific_name': 'Rosa',
        'description':
        'Mawar adalah tanaman semak yang memiliki bunga indah dengan berbagai warna. Mawar melambangkan cinta dan keindahan.',
        'image_url':
        'https://images.unsplash.com/photo-1518895949257-7621c3c786d7?w=400',
        'category': 'Ornamental',
        'origin': 'Asia',
        'care_level': 'Medium',
      },
      {
        'id': 2,
        'name': 'Anggrek',
        'scientific_name': 'Orchidaceae',
        'description':
        'Anggrek adalah salah satu keluarga bunga terbesar dengan lebih dari 25.000 spesies. Dikenal karena keindahan dan keunikannya.',
        'image_url':
        'https://images.unsplash.com/photo-1565011523534-747a8601f10a?w=400',
        'category': 'Tropical',
        'origin': 'Indonesia',
        'care_level': 'Hard',
      },
      {
        'id': 3,
        'name': 'Melati',
        'scientific_name': 'Jasminum',
        'description':
        'Melati adalah bunga nasional Indonesia yang memiliki aroma harum dan bunga putih kecil yang cantik.',
        'image_url':
        'https://images.unsplash.com/photo-1592729645009-b96d1e63d14b?w=400',
        'category': 'Fragrant',
        'origin': 'Indonesia',
        'care_level': 'Easy',
      },
      {
        'id': 4,
        'name': 'Tulip',
        'scientific_name': 'Tulipa',
        'description':
        'Tulip adalah bunga musim semi yang populer, berasal dari Asia Tengah dan dibudidayakan secara luas di Belanda.',
        'image_url':
        'https://images.unsplash.com/photo-1520763185298-1b434c919102?w=400',
        'category': 'Spring Flower',
        'origin': 'Netherlands',
        'care_level': 'Medium',
      },
      {
        'id': 5,
        'name': 'Bunga Matahari',
        'scientific_name': 'Helianthus annuus',
        'description':
        'Bunga matahari adalah tanaman tinggi dengan kepala bunga besar yang mengikuti arah matahari sepanjang hari.',
        'image_url':
        'https://images.unsplash.com/photo-1597848212624-e530e77aa7b6?w=400',
        'category': 'Summer Flower',
        'origin': 'North America',
        'care_level': 'Easy',
      },
      {
        'id': 6,
        'name': 'Sakura',
        'scientific_name': 'Prunus serrulata',
        'description':
        'Sakura atau bunga ceri Jepang adalah bunga yang melambangkan keindahan yang fana dan pembaruan kehidupan.',
        'image_url':
        'https://images.unsplash.com/photo-1522383225653-ed111181a951?w=400',
        'category': 'Ornamental',
        'origin': 'Japan',
        'care_level': 'Medium',
      },
      {
        'id': 7,
        'name': 'Lily',
        'scientific_name': 'Lilium',
        'description':
        'Lily adalah bunga yang elegan dengan kelopak besar dan warna-warna cerah. Sering digunakan untuk acara formal.',
        'image_url':
        'https://images.unsplash.com/photo-1594631626892-5e0a8a9e0dfa?w=400',
        'category': 'Ornamental',
        'origin': 'Europe',
        'care_level': 'Medium',
      },
      {
        'id': 8,
        'name': 'Kamboja',
        'scientific_name': 'Plumeria',
        'description':
        'Kamboja adalah bunga tropis dengan aroma harum yang kuat. Sering digunakan dalam upacara keagamaan di Asia.',
        'image_url':
        'https://images.unsplash.com/photo-1573155993874-d5d48af862ba?w=400',
        'category': 'Tropical',
        'origin': 'Central America',
        'care_level': 'Easy',
      },
      {
        'id': 9,
        'name': 'Lavender',
        'scientific_name': 'Lavandula',
        'description':
        'Lavender adalah tanaman aromatik dengan bunga ungu yang indah. Dikenal karena efek menenangkannya.',
        'image_url':
        'https://images.unsplash.com/photo-1500628550463-c8881a54d4d4?w=400',
        'category': 'Herb',
        'origin': 'Mediterranean',
        'care_level': 'Easy',
      },
      {
        'id': 10,
        'name': 'Dahlia',
        'scientific_name': 'Dahlia',
        'description':
        'Dahlia adalah bunga dengan berbagai bentuk dan warna. Mekar di musim panas hingga musim gugur.',
        'image_url':
        'https://images.unsplash.com/photo-1564419434770-ae4bb2b69ccd?w=400',
        'category': 'Ornamental',
        'origin': 'Mexico',
        'care_level': 'Medium',
      },
    ];
  }

  Future<List<Flower>> fetchFlowers() async {
    try {
      // Menggunakan mock data karena lebih reliable
      // Dalam implementasi nyata, ganti dengan API call
      await Future.delayed(const Duration(seconds: 1)); // Simulasi loading

      final mockData = getMockFlowers();
      return mockData.map((json) => Flower.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Gagal memuat data bunga: $e');
    }
  }

  // Method untuk mencari bunga berdasarkan nama
  Future<List<Flower>> searchFlowers(String query) async {
    try {
      final allFlowers = await fetchFlowers();
      return allFlowers
          .where((flower) =>
      flower.name.toLowerCase().contains(query.toLowerCase()) ||
          flower.scientificName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Gagal mencari bunga: $e');
    }
  }
}