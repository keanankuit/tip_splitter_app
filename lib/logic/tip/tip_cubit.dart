import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'tip_state.dart';

class TipCubit extends Cubit<TipState> {
  TipCubit() : super(TipInitial());

  double billAmount = 0;
  double tipPercentage = 0;
  int people = 1;

  void updateBillAmount(double amount) {
    billAmount = amount;
    emit(
      TipCalculated(
        billAmount: billAmount,
        tipPercentage: tipPercentage,
        people: people,
      ),
    );
    calculate();
  }

  void updateTipPercentage(double percentage) {
    tipPercentage = (percentage * 100).round() / 100;
    emit(
      TipCalculated(
        billAmount: billAmount,
        tipPercentage: tipPercentage,
        people: people,
      ),
    );
    calculate();
  }

  void decreasePeople() {
    people--;
    emit(
      TipCalculated(
        billAmount: billAmount,
        tipPercentage: tipPercentage,
        people: people,
      ),
    );
    calculate();
  }

  void increasePeople() {
    people++;
    emit(
      TipCalculated(
        billAmount: billAmount,
        tipPercentage: tipPercentage,
        people: people,
      ),
    );
    calculate();
  }

  void calculate() {
    final tipAmount = billAmount * tipPercentage;
    final totalAmount = billAmount + tipAmount;
    final perPersonAmount = totalAmount / people;

    emit(
      TipCalculated(
        billAmount: billAmount,
        tipPercentage: tipPercentage,
        people: people,
        tipAmount: tipAmount,
        totalAmount: totalAmount,
        perPersonAmount: perPersonAmount,
      ),
    );
  }
}
