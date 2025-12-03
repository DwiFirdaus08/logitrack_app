import 'dart:convert';
import '../models/delivery_task.dart';

class ApiService {
  //mengambil data dari server
  Future<List<DeliveryTask>> getTasks() async {
    await Future.delayed(const Duration(seconds: 2));

    // Data dummy
    String jsonString = '''
    [
      {
        "id": 101,
        "resi": "LOG-8821",
        "penerima": "Budi Santoso",
        "is_delivered": false
      },
      {
        "id": 102,
        "resi": "LOG-9932",
        "penerima": "Siti Aminah",
        "is_delivered": true
      },
      {
        "id": 103,
        "resi": "INV-2024001",
        "penerima": "PT. Makmur Jaya",
        "is_delivered": false
      }
    ]
    ''';

    // Parsing data
    List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => DeliveryTask.fromJson(json)).toList();
  }
}
