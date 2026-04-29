import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cosmetics Catalog',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const CosmeticsScreen(),
    );
  }
}

// Cosmetic Model
class Cosmetic {
  String name;
  String description;
  double price;
  String imageUrl;

  Cosmetic({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

// Sample Data
final List<Cosmetic> cosmeticsList = [
  Cosmetic(
    name: 'Lipstick',
    description: 'Long-lasting matte lipstick',
    price: 499,
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTt6BFqBh7YJGVwBXAryxjc6JAKHg_dWjQuyg&s',
  ),
  Cosmetic(
    name: 'Foundation',
    description: 'Smooth full coverage foundation',
    price: 899,
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSP0CHAOSFtTlmzGA1LBR27PnGi5s4xZQ-APg&s',
  ),
  Cosmetic(
    name: 'Eyeliner',
    description: 'Waterproof black eyeliner',
    price: 299,
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXWmR6c2eyFa5G6vSaPGRBVZhSGt8oHNzxhA&s',
  ),
  Cosmetic(
    name: 'Blush',
    description: 'Soft, natural blush for radiant cheeks',
    price: 399,
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtZ0B2bq4-Lm5bH01AM7bK5aFLFOP-JwbKPw&s',
  ),
];

class CosmeticsScreen extends StatefulWidget {
  const CosmeticsScreen({super.key});

  @override
  State<CosmeticsScreen> createState() => _CosmeticsScreenState();
}

class _CosmeticsScreenState extends State<CosmeticsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();

  void _addOrEditCosmetic({int? index}) {
    if (index != null) {
      _nameController.text = cosmeticsList[index].name;
      _descController.text = cosmeticsList[index].description;
      _priceController.text = cosmeticsList[index].price.toString();
      _imageController.text = cosmeticsList[index].imageUrl;
    } else {
      _nameController.clear();
      _descController.clear();
      _priceController.clear();
      _imageController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(index != null ? 'Edit Cosmetic' : 'Add Cosmetic'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(hintText: 'Name'),
              ),
              TextField(
                controller: _descController,
                decoration: const InputDecoration(hintText: 'Description'),
              ),
              TextField(
                controller: _priceController,
                decoration: const InputDecoration(hintText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: _imageController,
                decoration: const InputDecoration(hintText: 'Image URL'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = _nameController.text.trim();
              final desc = _descController.text.trim();
              final price = double.tryParse(_priceController.text) ?? 0;
              final image = _imageController.text.trim();

              if (name.isEmpty || desc.isEmpty || image.isEmpty || price <= 0) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content:
                        Text('⚠️ Please fill all fields and set valid price!'),
                    backgroundColor: Colors.redAccent,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }

              setState(() {
                if (index != null) {
                  cosmeticsList[index].name = name;
                  cosmeticsList[index].description = desc;
                  cosmeticsList[index].price = price;
                  cosmeticsList[index].imageUrl = image;
                } else {
                  cosmeticsList.add(Cosmetic(
                    name: name,
                    description: desc,
                    price: price,
                    imageUrl: image,
                  ));
                }
              });

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(index != null
                      ? '✅ Cosmetic updated successfully!'
                      : '✨ New cosmetic added successfully!'),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(index != null ? 'Save' : 'Add'),
          ),
        ],
      ),
    );
  }

  void _deleteCosmetic(int index) {
    final deletedItem = cosmeticsList[index].name;
    setState(() {
      cosmeticsList.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🗑️ $deletedItem deleted successfully!'),
        backgroundColor: Colors.pinkAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive columns based on screen width
    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 2;
    } else if (screenWidth < 900) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 4;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cosmetics Catalog'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _addOrEditCosmetic(),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: cosmeticsList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final cosmetic = cosmeticsList[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: Image.network(
                      cosmetic.imageUrl,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 110,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(Icons.broken_image,
                              color: Colors.grey, size: 40),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Text(
                      cosmetic.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      cosmetic.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Text(
                      '₹${cosmetic.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.green),
                        iconSize: 18,
                        onPressed: () => _addOrEditCosmetic(index: index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        iconSize: 18,
                        onPressed: () => _deleteCosmetic(index),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
