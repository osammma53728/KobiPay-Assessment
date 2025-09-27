part of 'transactions_cubit.dart';


abstract class TransactionsState  {
const TransactionsState();

}


class TransactionsInitial extends TransactionsState {}
class TransactionsLoading extends TransactionsState {}


class TransactionsLoaded extends TransactionsState {
final List<TransactionModel> transactions;
const TransactionsLoaded({required this.transactions});

}


class TransactionsError extends TransactionsState {
final String message;
const TransactionsError({required this.message});

}