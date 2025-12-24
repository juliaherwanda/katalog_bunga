import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/flower.dart';
import '../providers/flower_provider.dart';

class AddEditFlowerScreen extends StatefulWidget {
  final Flower? flower;

  const AddEditFlowerScreen({super.key, this.flower});

  @override
  State<AddEditFlowerScreen> createState() => _AddEditFlowerScreenState();
}

class _AddEditFlowerScreenState extends State<AddEditFlowerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _scientificNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _originController = TextEditingController();

  String _selectedCategory = 'Ornamental';
  String _selectedCareLevel = 'Medium';

  final List<String> _categories = [
    'Ornamental',
    'Tropical',
    'Fragrant',
    'Spring Flower',
    'Summer Flower',
    'Herb',
  ];

  final List<String> _careLevels = ['Easy', 'Medium', 'Hard'];

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.flower != null) {
      _nameController.text = widget.flower!.name;
      _scientificNameController.text = widget.flower!.scientificName;
      _descriptionController.text = widget.flower!.description;
      _imageUrlController.text = widget.flower!.imageUrl;
      _originController.text = widget.flower!.origin;
      _selectedCategory = widget.flower!.category;
      _selectedCareLevel = widget.flower!.careLevel;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _scientificNameController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _originController.dispose();
    super.dispose();
  }

  Future<void> _saveFlower() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final flower = Flower(
      id: widget.flower?.id,
      name: _nameController.text,
      scientificName: _scientificNameController.text,
      description: _descriptionController.text,
      imageUrl: _imageUrlController.text,
      category: _selectedCategory,
      origin: _originController.text,
      careLevel: _selectedCareLevel,
    );

    try {
      final provider = Provider.of<FlowerProvider>(context, listen: false);

      if (widget.flower == null) {
        await provider.addMyFlower(flower);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Bunga berhasil ditambahkan'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        await provider.updateMyFlower(flower);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Bunga berhasil diupdate'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.flower == null ? 'Tambah Bunga' : 'Edit Bunga'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Bunga',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.local_florist),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama bunga tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _scientificNameController,
              decoration: const InputDecoration(
                labelText: 'Nama Ilmiah',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.science),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama ilmiah tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: _categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _originController,
              decoration: const InputDecoration(
                labelText: 'Asal',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.public),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Asal tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCareLevel,
              decoration: const InputDecoration(
                labelText: 'Tingkat Perawatan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.spa),
              ),
              items: _careLevels.map((level) {
                return DropdownMenuItem(
                  value: level,
                  child: Text(level),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCareLevel = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 4,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Deskripsi tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _imageUrlController,
              decoration: const InputDecoration(
                labelText: 'URL Gambar',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
                hintText: 'https://example.com/image.jpg',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'URL gambar tidak boleh kosong';
                }
                if (!value.startsWith('http')) {
                  return 'URL harus dimulai dengan http atau https';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _saveFlower,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : Text(
                widget.flower == null ? 'Tambah Bunga' : 'Update Bunga',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}