import 'package:material_ui/material_ui.dart';
import '../models/transaction.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String category = 'Food';
  bool isIncome = false;
  DateTime date = DateTime.now();
  String message = '';

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => date = picked);
  }

  void save() {
    final title = titleController.text.trim();
    final amount = double.tryParse(amountController.text);
    if (title.isEmpty || amount == null || !amount.isFinite || amount <= 0) {
      setState(() => message = 'Enter a title and an amount above 0');
      return;
    }
    Navigator.pop(
      context,
      Transaction(
        title: title,
        amount: amount,
        category: category,
        date: date,
        isIncome: isIncome,
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount (₦)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButton<String>(
                isExpanded: true,
                value: category,
                items: ['Food', 'Transport', 'Data', 'Other']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) => setState(() => category = value!),
              ),
              SwitchListTile(
                title: const Text('This is income'),
                value: isIncome,
                onChanged: (value) => setState(() => isIncome = value),
              ),
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text('${date.day}/${date.month}/${date.year}'),
                trailing: const Text('Change'),
                onTap: pickDate,
              ),
              Text(message, style: const TextStyle(color: Colors.red)),
              FilledButton(onPressed: save, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}