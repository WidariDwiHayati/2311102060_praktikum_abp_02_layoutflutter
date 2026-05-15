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
      title: 'Demo Widget Flutter',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const WidgetDemoScreen(),
    );
  }
}

class WidgetDemoScreen extends StatelessWidget {
  const WidgetDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> dataArray = ['Apel', 'Mangga', 'Jeruk', 'Anggur'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kumpulan Widget UI'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            const SectionTitle(title: '1 & 6. Container & Stack'),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.purple[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                Container(
                  width: 200,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.green[400],
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const Text(
                  'Tampilan Bertumpuk',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const SectionTitle(title: '2. GridView (6 Item)'),
            GridView.count(
              shrinkWrap: true, 
              physics: const NeverScrollableScrollPhysics(), 
              crossAxisCount: 3, 
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1, 
              children: List.generate(6, (index) {
                return Container(
                  decoration: BoxDecoration(
                    color: index.isEven ? Colors.green[400] : Colors.purple[400],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'Grid ${index + 1}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white, 
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),

            const SectionTitle(title: '3. ListView (Item A, B, C)'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.purple[100],
                      foregroundColor: Colors.purple[900],
                      child: const Text('A'),
                    ),
                    title: const Text('Item A'),
                    subtitle: const Text('Ini adalah item pertama'),
                  ),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green[100],
                      foregroundColor: Colors.green[900],
                      child: const Text('B'),
                    ),
                    title: const Text('Item B'),
                    subtitle: const Text('Ini adalah item kedua'),
                  ),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.purple[100],
                      foregroundColor: Colors.purple[900],
                      child: const Text('C'),
                    ),
                    title: const Text('Item C'),
                    subtitle: const Text('Ini adalah item ketiga'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const SectionTitle(title: '4. ListView.builder'),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dataArray.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  child: ListTile(
                    leading: const Icon(Icons.data_array, color: Colors.green),
                    title: Text('Data dari Array: ${dataArray[index]}'),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            const SectionTitle(title: '5. ListView.separated'),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                separatorBuilder: (context, index) {
                  return Divider(
                    color: Colors.purple[200],
                    thickness: 2,
                    height: 1, 
                  );
                },
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.format_list_bulleted, color: Colors.purple[400]),
                    title: Text('List Item ke-${index + 1}'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }
}