import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tip_splitter_app/logic/tip/tip_cubit.dart';
import 'package:tip_splitter_app/ui/home_screen.dart';

class TipSplitterApp extends StatelessWidget {
  const TipSplitterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => TipCubit(),
        child: HomeScreen(),
      ),
    );
  }
}
