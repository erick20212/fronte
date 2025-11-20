import 'package:examen/features/plato/domain/entities/plato.dart';
import 'package:examen/features/plato/data/service/plato_service.dart';


class ObtenerPlatos {
  final PlatoService platoService;

  ObtenerPlatos(this.platoService);

  Future<List<Plato>> call() async {
    final platosModel = await platoService.obtenerPlatos();  // Obtener los modelos desde el servicio
    return platosModel.map((model) => model.toEntity()).toList();  // Convertir los modelos en entidades
  }
}
