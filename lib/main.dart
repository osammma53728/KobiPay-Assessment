import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants.dart';
import 'data/repository/transaction_repository.dart';
import 'features/transactions/application/transactions_cubit.dart';
import 'features/transactions/presentation/screens/transaction_summary_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final repo = TransactionRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => TransactionsCubit(repository: repo),
        ),
      ],
      child: MaterialApp(
        title: 'KobiPay Assessment',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: kBackground,
          appBarTheme: const AppBarTheme(
            backgroundColor: kBackground,
            elevation: 0,
          ),
        ),
        home: const TransactionSummaryScreen(),
      ),
    );
  }
}
