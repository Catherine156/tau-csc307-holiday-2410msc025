import 'package:material_ui/material_ui.dart';
import '../models/transaction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> transactions = [];

  double total(bool isIncome) {
    double sum = 0;
    for (final t in transactions) {
      if (t.isIncome == isIncome) sum += t.amount;
    }
    return sum;
  }

  String money(double amount) => '₦${amount.toStringAsFixed(2)}';

  Widget smallCard(String label, double amount, IconData icon, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 8),
              Text(label),
              FittedBox(
                child: Text(
                  money(amount),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final income = total(true);
    final expense = total(false);

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Colors.teal, Colors.indigo],
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Balance',
                      style: TextStyle(color: Colors.white70),
                    ),
                    FittedBox(
                      child: Text(
                        money(income - expense),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  smallCard('Income', income, Icons.arrow_downward, Colors.green),
                  smallCard('Expenses', expense, Icons.arrow_upward, Colors.red),
                ],
              ),
              const SizedBox(height: 32),
              if (transactions.isEmpty)
                const Column(
                  children: [
                    Icon(Icons.receipt_long, size: 64, color: Colors.grey),
                    Text('No transactions yet'),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}