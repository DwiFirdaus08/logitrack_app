import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/delivery_task.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ApiService _apiService = ApiService();
  late Future<List<DeliveryTask>> _futureTasks;

  @override
  void initState() {
    super.initState();
    // Memanggil API saat halaman pertama dibuka
    _futureTasks = _apiService.getTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Pengiriman")),
      // FutureBuilder
      body: FutureBuilder<List<DeliveryTask>>(
        future: _futureTasks,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          // Has Data
          else if (snapshot.hasData) {
            final tasks = snapshot.data!;

            // Menampilkan list data
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];

                // Desain Item Pengiriman
                return Card(
                  elevation: 4.0,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.local_shipping,
                      size: 32.0,
                      color: Colors.blueGrey,
                    ),
                    title: Text(
                      task.resi,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Penerima: ${task.penerima}"),
                    trailing: Text(
                      task.isDelivered ? "Selesai" : "Proses",
                      style: TextStyle(
                        color: task.isDelivered ? Colors.green : Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            );
          }
          // Default jika data kosong
          return const Center(child: Text("Tidak ada data pengiriman"));
        },
      ),
    );
  }
}
