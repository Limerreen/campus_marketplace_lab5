import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/item.dart';
import 'models/favorites_model.dart';
import 'widgets/item_list_section.dart';
import 'favorites_page.dart';

// เปลี่ยนเป็น StatefulWidget เพราะต้องเก็บ Ephemeral State (searchQuery)
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Ephemeral State เก็บคำค้นหาเฉพาะหน้า Home
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // กรองรายการสินค้า catalog ตามคำค้นหา (ไม่สนตัวพิมพ์เล็ก-ใหญ่)
    final filteredCatalog = catalog.where((item) {
      return item.title.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Marketplace'),
        actions: [
          IconButton(
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite),
                Text(' ${context.watch<FavoritesModel>().itemCount}'),
              ],
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesPage()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ช่องค้นหาสินค้า (Search Box)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'ค้นหาสินค้า...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  // ใช้ setState ธรรมดาเพื่ออัปเดตคำค้นหาเฉพาะในหน้านี้
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),
            // รายการสินค้าที่ผ่านการกรองแล้ว
            ItemListSection(catalog: filteredCatalog),
          ],
        ),
      ),
    );
  }
}
