import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tip_splitter_app/logic/tip/tip_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tip Splitter')),
      body: BlocBuilder<TipCubit, TipState>(
        builder: (context, state) {
          final tipPercentage = state is TipCalculated
              ? state.tipPercentage
              : 0.00;
          final people = state is TipCalculated ? state.people : 1;
          final tipAmount = state is TipCalculated ? state.tipAmount : 0.0;
          final totalAmount = state is TipCalculated ? state.totalAmount : 0.0;
          final perPersonAmount = state is TipCalculated
              ? state.perPersonAmount
              : 0.0;
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              const Text('Bill amount:'),
              TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  context.read<TipCubit>().updateBillAmount(
                    double.tryParse(value) ?? 0,
                  );
                },
              ),
              SizedBox(height: 16.0),
              const Text('Tip:'),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: tipPercentage,
                      onChanged: (value) {
                        context.read<TipCubit>().updateTipPercentage(value);
                      },
                      divisions: 20,
                    ),
                  ),
                  Text('${(tipPercentage * 100).toStringAsFixed(0)}%'),
                ],
              ),
              SizedBox(height: 16.0),
              const Text('Split:'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      if (people > 1) {
                        context.read<TipCubit>().decreasePeople();
                      }
                    },
                    icon: Icon(Icons.remove),
                  ),
                  Text('$people people'),
                  IconButton(
                    onPressed: () {
                      context.read<TipCubit>().increasePeople();
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
              SizedBox(height: 330.0),
              Divider(),
              Row(
                children: [
                  Text('Tip:'),
                  Spacer(),
                  Text('R ${tipAmount?.toStringAsFixed(2) ?? '0.00'}'),
                ],
              ),
              Row(
                children: [
                  Text('Total:'),
                  Spacer(),
                  Text('R ${totalAmount?.toStringAsFixed(2) ?? '0.00'}'),
                ],
              ),
              Row(
                children: [
                  Text('Per person:'),
                  Spacer(),
                  Text('R ${perPersonAmount?.toStringAsFixed(2) ?? '0.00'}'),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
