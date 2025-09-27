import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:my_app/data/models/transaction_model.dart';

class TransactionDetailScreen extends StatefulWidget {
  final TransactionModel transaction;

  const TransactionDetailScreen({
    Key? key,
    required this.transaction,
  }) : super(key: key);

  @override
  State<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState extends State<TransactionDetailScreen> {
  late TransactionModel t;
  bool refunded = false;

  @override
  void initState() {
    super.initState();
    t = widget.transaction;
    refunded = t.status == 'Refunded';
  }

  void _doRefund() {
    if (refunded) return;

    setState(() => refunded = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Refund successful')),
    );

    Future.delayed(const Duration(milliseconds: 400), () {
      Navigator.of(context).pop(true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Transaction Detail',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 44,
              backgroundColor: Colors.grey[100],
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: t.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorWidget: (c, s, d) => const Icon(Icons.store),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              t.merchant,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              t.method,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 18),
            Text(
              '\$${t.amount.abs().toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(refunded ? 'Refunded' : t.status),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: refunded ? null : _doRefund,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
                child: Text(refunded ? 'Refunded' : 'Refund'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
