import 'package:counterapp/cuibt/counter_state.dart';
import 'package:bloc/bloc.dart';

class CounterCuibt extends Cubit<CounterState> {
  CounterCuibt() : super(counterAIncrementState());

  int TeamAPints = 0;
  int TeamBPints = 0;

  void TeamsIncreament({required String team, required int buttonNumber}) {
    if (team == 'A') {
      TeamAPints += buttonNumber;
      emit(counterAIncrementState());
    } else {
      TeamBPints += buttonNumber;
      emit(counterBIncrementState());
    }
  }

  void resetPoints() {
    TeamAPints = 0;
    TeamBPints = 0;
    emit(ResetState());
  }
}
