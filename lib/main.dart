import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab3_pam/injection_container.dart' as di;
import 'package:lab3_pam/presentation/bloc/feed_bloc.dart';
import 'package:lab3_pam/presentation/bloc/doctor_details_bloc.dart';
import 'package:lab3_pam/presentation/pages/feed_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<FeedBloc>()),
        BlocProvider(create: (_) => di.sl<DoctorDetailsBloc>()),
      ],
      child: MaterialApp(
        title: 'Medical App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const FeedPage(),
      ),
    );
  }
}
