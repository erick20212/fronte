import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:examen/features/plato/data/models/plato_model.dart';

class PlatoRepository {
  final http.Client client;

  PlatoRepository({required this.client});

  // Método para obtener los platos desde la API (simulamos un GET)
  Future<List<PlatoModel>> obtenerPlatos() async {
    const url = 'https://api.example.com/platos'; // Asegúrate de cambiar esto con tu API

    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((platoJson) => PlatoModel.fromJson(platoJson)).toList();
    } else {
      throw Exception('Error al obtener los platos');
    }
  }

  // Método para crear un nuevo plato
  Future<void> crearPlato(PlatoModel plato) async {
    const url = 'https://api.example.com/platos'; // Asegúrate de cambiar esto con tu API

    final response = await client.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(plato.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Error al crear el plato');
    }
  }
}
