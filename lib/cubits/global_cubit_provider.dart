import 'package:cat_breed/cubits/cat_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

class GlobalCubitProvider extends StatelessWidget {
  final MaterialApp materialApp;

  const GlobalCubitProvider({super.key, required this.materialApp});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <SingleChildWidget>[
        BlocProvider<CatCubit>(create: (BuildContext context) => CatCubit()),
      ],
      child: materialApp,
    );
  }
}
