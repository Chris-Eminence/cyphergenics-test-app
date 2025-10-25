// main.dart
 import 'package:cyphagenics_test/feature/more_details_page/bloc/crypto_details_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'feature/homepage/bloc/homepage_bloc.dart';
import 'feature/homepage/ui/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomepageBloc>(
          create: (context) => HomepageBloc(),
        ),
        // Add more BLoCs here as needed
        BlocProvider<CryptoDetailsBloc>(
          create: (context) => CryptoDetailsBloc(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Crypto App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const Homepage(),
      ),
    );
  }
}