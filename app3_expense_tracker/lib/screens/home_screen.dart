import 'package:material_ui/material_ui.dart';
import '../models/transaction.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> transactions = [];
  String filter = 'All';

  List<Transaction> get shown => transactions.where((t) {
    if (filter == 'All') return true;
    if (filter == 'Income') return t.isIncome;
    if (filter == 'Expense') return !t.isIncome;
    return t.category == filter;
  }).toList();

  double total(bool isIncome) {
    double sum = 0;
    for (final t in transactions) {
      if (t.isIncome == isIncome) sum += t.amount;
    }
    return sum;
  }

  String money(double amount) => '₦${amount.toStringAsFixed(2)}';

  void delete(Transaction t) {
    final index = transactions.indexOf(t);
    setState(() => transactions.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${t.title} deleted'),
        persist: false,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(() => transactions.insert(index, t)),
        ),
      ),
    );
  }

  Future<void> openAddScreen() async {
    final result = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (context) => const AddTransactionScreen()),
    );
    if (result != null) setState(() => transactions.insert(0, result));
  }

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

  Widget transactionCard(Transaction t) {
    final color = t.isIncome ? Colors.green : Colors.red;
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(t.isIncome ? Icons.arrow_downward : Icons.arrow_upward),
        ),
        title: Text(t.title),
        subtitle: Text(
          '${t.category} • ${t.date.day}/${t.date.month}/${t.date.year}',
        ),
        trailing: Text(
          money(t.amount),
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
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
              const SizedBox(height: 16),
              DropdownButton<String>(
                isExpanded: true,
                value: filter,
                items: [
                  'All', 'Income', 'Expense', 'Food', 'Transport', 'Data', 'Other'
                ]
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (value) => setState(() => filter = value!),
              ),
              if (shown.isEmpty)
                const Column(
                  children: [
                    Icon(Icons.receipt_long, size: 64, color: Colors.grey),
                    Text('No transactions to show'),
                  ],
                ),
              for (final t in shown)
                Dismissible(
                  key: ObjectKey(t),
                  background: Container(
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) => delete(t),
                  child: transactionCard(t),
                ),
            ],
          ),
        ),
      ),
    );
  }
}