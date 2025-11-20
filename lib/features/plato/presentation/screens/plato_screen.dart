import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:examen/features/plato/data/repositories/plato_repository.dart';
import 'package:examen/features/plato/data/service/plato_service.dart';
import 'package:examen/features/plato/presentation/blocs/plato_bloc.dart';

class PlatoScreen extends StatelessWidget {
  const PlatoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PlatoBloc(
        platoRepository: PlatoRepository(client: http.Client()),
      )..add(CargarPlatos()), // Cargar los platos al iniciar la pantalla
      child: Scaffold(
        appBar: AppBar(title: const Text('Platos')),
        body: BlocBuilder<PlatoBloc, PlatoState>(
          builder: (context, state) {
            if (state is PlatoCargando) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PlatoCargado) {
              return ListView.builder(
                itemCount: state.platos.length,
                itemBuilder: (context, index) {
                  final plato = state.platos[index];
                  return ListTile(
                    title: Text(plato.nombre),
                    subtitle: Text(plato.descripcion),
                    trailing: Text('\$${plato.precio.toStringAsFixed(2)}'),
                  );
                },
              );
            } else if (state is PlatoError) {
              return Center(child: Text(state.mensaje));
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // Lógica para agregar un plato
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
