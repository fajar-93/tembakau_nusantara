import 'package:flutter/material.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edukasi Tembakau'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 4,
        itemBuilder: (context, index) {
          final articles = [
            {'title': 'Sejarah Tembakau di Nusantara', 'desc': 'Menelusuri jejak masuknya tembakau ke Indonesia.', 'date': '12 Apr 2024'},
            {'title': 'Cara Merawat Tanaman Tembakau', 'desc': 'Tips dan trik agar panen tembakau melimpah.', 'date': '05 Apr 2024'},
            {'title': 'Mengenal Tembakau Srintil', 'desc': 'Mengapa tembakau ini disebut sebagai tembakau sultan?', 'date': '28 Mar 2024'},
            {'title': 'Proses Fermentasi Tembakau', 'desc': 'Rahasia di balik aroma khas tembakau berkualitas.', 'date': '15 Mar 2024'},
          ];
          
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {},
              child: Row(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.8),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                    ),
                    child: const Icon(Icons.menu_book, color: Colors.white, size: 32),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            articles[index]['title']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            articles[index]['desc']!,
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            articles[index]['date']!,
                            style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 11, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
