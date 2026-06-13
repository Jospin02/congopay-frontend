import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';
import '../providers/auth_provider.dart';
import '../models/transaction_model.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  @override
  void initState() {
    super.initState();
    // On charge l'historique dès l'ouverture de l'écran
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().fetchHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    // On récupère l'ID de l'utilisateur connecté
    final myId = context.read<AuthProvider>().user?['id'];

    return Consumer<TransactionProvider>(
      builder: (context, provider, _) {
        // 1. Chargement
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. Erreur
        if (provider.error != null) {
          return _buildError(provider);
        }

        // 3. Liste vide
        if (provider.transactions.isEmpty) {
          return const Center(child: Text('Aucune transaction pour le moment'));
        }

        // 4. Liste des transactions (avec pull-to-refresh)
        return RefreshIndicator(
          onRefresh: () => provider.fetchHistory(),
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.transactions.length,
            itemBuilder: (context, index) {
              final tx = provider.transactions[index];
              return _buildTransactionTile(tx, myId);
            },
          ),
        );
      },
    );
  }

  // Carte d'une transaction
  Widget _buildTransactionTile(TransactionModel tx, String? myId) {
    final bool isSent = tx.senderId == myId;
    final Color color = isSent ? Colors.red : Colors.green;
    final IconData icon = isSent ? Icons.arrow_upward : Icons.arrow_downward;
    final String sign = isSent ? '-' : '+';
    final String otherParty = isSent ? tx.receiverName : tx.senderName;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(
          otherParty,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tx.description ?? 'Transaction'),
            Text(
              DateFormat('dd/MM/yyyy à HH:mm').format(tx.createdAt),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '$sign ${tx.amount.toStringAsFixed(0)} ${tx.currency}',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            _buildStatusBadge(tx.status),
          ],
        ),
      ),
    );
  }

  // Badge de statut
  Widget _buildStatusBadge(String status) {
    Color c;
    switch (status) {
      case 'SUCCESS':
        c = Colors.green;
        break;
      case 'PENDING':
        c = Colors.orange;
        break;
      default:
        c = Colors.red;
    }
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: c.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(color: c, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Affichage d'erreur avec bouton réessayer
  Widget _buildError(TransactionProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 12),
          Text(provider.error!),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => provider.fetchHistory(),
            child: const Text('Réessayer'),
          ),
        ],
      ),
    );
  }
}
