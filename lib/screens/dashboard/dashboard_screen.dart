import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/transaction_provider.dart';
import '../../providers/category_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/transaction_model.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../transactions/add_transaction_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final categoryProvider = Provider.of<CategoryProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    final currencyFormat = NumberFormat.currency(
      symbol: authProvider.userProfile?.currencyCode ?? 'UYU',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // TODO: Implement notifications
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Refresh data
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Balance Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.balance,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        currencyFormat.format(transactionProvider.balance),
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              color: transactionProvider.balance >= 0
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.income,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                currencyFormat.format(transactionProvider.totalIncome),
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.expenses,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                currencyFormat.format(transactionProvider.totalExpenses),
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Expenses by Category Chart
              if (transactionProvider.expenses.isNotEmpty) ...[
                Text(
                  l10n.byCategory,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      height: 200,
                      child: _ExpensesPieChart(
                        transactions: transactionProvider.expenses,
                        categoryProvider: categoryProvider,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // Recent Transactions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.recentTransactions,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: () {
                      // TODO: Navigate to all transactions
                    },
                    child: Text(l10n.all),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              if (transactionProvider.transactions.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.receipt_long,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.noTransactions,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey.shade600,
                              ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...transactionProvider.transactions.take(5).map(
                      (transaction) => _TransactionTile(
                        transaction: transaction,
                        category: categoryProvider.getCategoryById(transaction.categoryId),
                        currencyFormat: currencyFormat,
                      ),
                    ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTransactionScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ExpensesPieChart extends StatelessWidget {
  final List<TransactionModel> transactions;
  final CategoryProvider categoryProvider;

  const _ExpensesPieChart({
    required this.transactions,
    required this.categoryProvider,
  });

  @override
  Widget build(BuildContext context) {
    final categoryTotals = <String, double>{};

    for (var transaction in transactions) {
      categoryTotals[transaction.categoryId] =
          (categoryTotals[transaction.categoryId] ?? 0) + transaction.amount;
    }

    final sections = categoryTotals.entries.map((entry) {
      final category = categoryProvider.getCategoryById(entry.key);
      return PieChartSectionData(
        value: entry.value,
        title: '${((entry.value / transactions.fold(0.0, (sum, t) => sum + t.amount)) * 100).toStringAsFixed(0)}%',
        color: category?.color ?? Colors.grey,
        radius: 80,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return PieChart(
      PieChartData(
        sections: sections,
        sectionsSpace: 2,
        centerSpaceRadius: 40,
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final dynamic category;
  final NumberFormat currencyFormat;

  const _TransactionTile({
    required this.transaction,
    required this.category,
    required this.currencyFormat,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: category?.color ?? Colors.grey,
          child: Icon(
            _getIconData(category?.iconName ?? 'category'),
            color: Colors.white,
          ),
        ),
        title: Text(category?.name ?? 'Unknown'),
        subtitle: Text(
          transaction.description ?? DateFormat.yMd().format(transaction.date),
        ),
        trailing: Text(
          '${transaction.type == TransactionType.expense ? '-' : '+'} ${currencyFormat.format(transaction.amount)}',
          style: TextStyle(
            color: transaction.type == TransactionType.expense
                ? Colors.red
                : Colors.green,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    final iconMap = {
      'restaurant': Icons.restaurant,
      'directions_car': Icons.directions_car,
      'movie': Icons.movie,
      'shopping_bag': Icons.shopping_bag,
      'local_hospital': Icons.local_hospital,
      'receipt': Icons.receipt,
      'attach_money': Icons.attach_money,
      'home': Icons.home,
      'flight': Icons.flight,
      'school': Icons.school,
      'fitness_center': Icons.fitness_center,
      'pets': Icons.pets,
      'sports_soccer': Icons.sports_soccer,
      'music_note': Icons.music_note,
      'computer': Icons.computer,
      'phone_android': Icons.phone_android,
      'coffee': Icons.coffee,
      'local_cafe': Icons.local_cafe,
      'category': Icons.category,
    };
    return iconMap[iconName] ?? Icons.category;
  }
}
