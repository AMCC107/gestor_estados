import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterInitial()) {
    on<CounterIncrementEvent>((event, emit) {
      emit(CounterUpdate(state.counter + 1));
    });

    on<CounterDecrementEvent>((event, emit) {
      emit(CounterUpdate(state.counter - 1));
    });

    on<CounterResetEvent>((event, emit) {
      emit(const CounterUpdate(0));
    });
  }
}