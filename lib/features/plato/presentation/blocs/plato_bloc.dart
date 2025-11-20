import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:examen/features/plato/domain/entities/plato.dart';
import 'package:examen/features/plato/data/repositories/plato_repository.dart';
import 'package:examen/features/plato/data/models/plato_model.dart';

// Definir los posibles eventos
abstract class PlatoEvent {}

class CargarPlatos extends PlatoEvent {}

class CrearPlato extends PlatoEvent {
  final PlatoModel plato;
  CrearPlato(this.plato);
}

// Definir los posibles estados
abstract class PlatoState {}

class PlatoInitial extends PlatoState {}

class PlatoCargando extends PlatoState {}

class PlatoCargado extends PlatoState {
  final List<Plato> platos;
  PlatoCargado(this.platos);
}

class PlatoError extends PlatoState {
  final String mensaje;
  PlatoError(this.mensaje);
}

class PlatoBloc extends Bloc<PlatoEvent, PlatoState> {
  final PlatoRepository platoRepository;

  PlatoBloc({required this.platoRepository}) : super(PlatoInitial()) {
    on<CargarPlatos>(_onCargarPlatos);
    on<CrearPlato>(_onCrearPlato);
  }

  Future<void> _onCargarPlatos(CargarPlatos event, Emitter<PlatoState> emit) async {
    emit(PlatoCargando());
    try {
      final platosModel = await platoRepository.obtenerPlatos();
      final platos = platosModel.map((model) => model.toEntity()).toList();
      emit(PlatoCargado(platos));
    } catch (e) {
      emit(PlatoError('Error al cargar los platos'));
    }
  }

  Future<void> _onCrearPlato(CrearPlato event, Emitter<PlatoState> emit) async {
    try {
      await platoRepository.crearPlato(event.plato);
      emit(PlatoCargando());
      add(CargarPlatos()); // Recargar los platos después de agregar uno nuevo
    } catch (e) {
      emit(PlatoError('Error al crear el plato'));
    }
  }
}
