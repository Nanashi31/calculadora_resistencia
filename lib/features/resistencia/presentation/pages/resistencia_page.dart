import 'package:calculadora_resistencia/features/resistencia/presentation/widgets/band_selector.dart';
import 'package:calculadora_resistencia/features/resistencia/presentation/widgets/resistor_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:calculadora_resistencia/features/resistencia/presentation/cubit/resistor_cubit.dart';
import 'package:calculadora_resistencia/features/resistencia/presentation/cubit/resistor_state.dart';

class ResistenciaPage extends StatelessWidget {
  const ResistenciaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Resistencia'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<ResistorCubit, ResistorState>(
          builder: (context, state) {
            return Column(
              children: [
                BandSelector(
                  label: 'Banda 1',
                  currentValue: state.band1,
                  items: const ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'],
                  onChanged: (val) {
                    context.read<ResistorCubit>().setBand1(val);
                    context.read<ResistorCubit>().calculateResult();
                  },
                ),
                BandSelector(
                  label: 'Banda 2',
                  currentValue: state.band2,
                  items: const ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'],
                  onChanged: (val) {
                    context.read<ResistorCubit>().setBand2(val);
                    context.read<ResistorCubit>().calculateResult();
                  },
                ),
                BandSelector(
                  label: 'Multiplicador',
                  currentValue: state.multiplier,
                  items: const ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'gold', 'silver'],
                  onChanged: (val) {
                    context.read<ResistorCubit>().setMultiplier(val);
                    context.read<ResistorCubit>().calculateResult();
                  },
                ),
                BandSelector(
                  label: 'Tolerancia',
                  currentValue: state.tolerance,
                  items: const ['brown', 'red', 'green', 'blue', 'violet', 'grey', 'gold', 'silver'],
                  onChanged: (val) {
                    context.read<ResistorCubit>().setTolerance(val);
                    context.read<ResistorCubit>().calculateResult();
                  },
                ),
                const SizedBox(height: 20),
                if (state.result.isEmpty)
                  const Text('Seleccione las bandas de color.')
                else
                  ResistorDisplay(value: state.result),
              ],
            );
          },
        ),
      ),
    );
  }
}
