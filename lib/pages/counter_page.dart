import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador con BLoC'),
      ),
      body: Center(
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            Color textColor = Colors.black;
            if (state.counter > 0) {
              textColor = Colors.green;
            } else if (state.counter < 0) {
              textColor = Colors.red;
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'Valor actual:',
                  style: TextStyle(fontSize: 24),
                ),
                Text(
                  '${state.counter}',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FloatingActionButton(
                      onPressed: () =>
                          context.read<CounterBloc>().add(CounterDecrementEvent()),
                      tooltip: 'Decrementar',
                      child: const Icon(Icons.remove),
                    ),
                    FloatingActionButton(
                      onPressed: () =>
                          context.read<CounterBloc>().add(CounterResetEvent()),
                      tooltip: 'Reiniciar',
                      child: const Icon(Icons.refresh),
                    ),
                    FloatingActionButton(
                      onPressed: () =>
                          context.read<CounterBloc>().add(CounterIncrementEvent()),
                      tooltip: 'Incrementar',
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}