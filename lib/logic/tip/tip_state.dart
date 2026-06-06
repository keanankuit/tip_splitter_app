part of 'tip_cubit.dart';

@immutable
abstract class TipState {}

class TipInitial extends TipState {}

class TipCalculated extends TipState {
  final double billAmount;
  final double tipPercentage;
  final int people;
  final double? tipAmount;
  final double? totalAmount;
  final double? perPersonAmount;

  TipCalculated({
    required this.billAmount,
    required this.tipPercentage,
    required this.people,
     this.tipAmount,
     this.totalAmount,
     this.perPersonAmount,
  });
}
