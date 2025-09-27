import 'package:bloc/bloc.dart';
import 'package:my_app/data/models/transaction_model.dart';
import 'package:my_app/data/repository/transaction_repository.dart';


part 'transactions_state.dart';


class TransactionsCubit extends Cubit<TransactionsState> {
final TransactionRepository repository;


TransactionsCubit({required this.repository}) : super(TransactionsInitial());


Future<void> loadTransactions() async {
emit(TransactionsLoading());
try {
final list = await repository.fetchTransactionsFromAssets();
emit(TransactionsLoaded(transactions: list));
} catch (e) {
emit(TransactionsError(message: e.toString()));
 }
}


void refundTransaction(int id) {
final s = state;
if (s is TransactionsLoaded) {
final updated = s.transactions.map((t) {
if (t.id == id) return t.copyWith(status: 'Refunded');
return t;
}).toList();
emit(TransactionsLoaded(transactions: updated));
    }
  }
}