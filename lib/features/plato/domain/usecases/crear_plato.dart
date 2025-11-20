import 'package:examen/features/plato/data/models/plato_model.dart';
import 'package:examen/features/plato/data/service/plato_service.dart';

class CrearPlato {
  final PlatoService platoService;

  CrearPlato(this.platoService);

  Future<void> call(PlatoModel plato) async {
    return await platoService.crearPlato(plato);
  }
}
