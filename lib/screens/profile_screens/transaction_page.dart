import 'package:flutter/material.dart';
import 'package:loyaltyapp/controllers/history_controller.dart';
import 'package:loyaltyapp/models/history_models.dart';
import 'package:loyaltyapp/l10n/app_localizations.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  final HistoryController _controller = HistoryController();
  late Future<LoyaltyHistoryResponse> _futureHistory;

  int pageNumber = 1;
  final int pageSize = 10;

  @override
  void initState() {
    super.initState();
    _futureHistory = _controller.fetchLoyaltyHistory(
      pageNumber: pageNumber,
      pageSize: pageSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).t("transaction_history"),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<LoyaltyHistoryResponse>(
        future: _futureHistory,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                AppLocalizations.of(context)
                    .t("error_generic")
                    .replaceAll("{error}", snapshot.error.toString()),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.data.isEmpty) {
            return Center(
              child: Text(
                AppLocalizations.of(context).t("no_transactions"),
              ),
            );
          }

          final transactions = snapshot.data!.data;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: transactions.length,
            itemBuilder: (context, index) {
              final tx = transactions[index];
              final bool isAdded = tx.loyaltyPointsAdded > 0;
              final double points =
                  isAdded ? tx.loyaltyPointsAdded : tx.loyaltyPointsDeducted;

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isAdded ? Colors.green : Colors.redAccent,
                    child: Icon(
                      isAdded ? Icons.arrow_downward : Icons.arrow_upward,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(
                    tx.loyaltyPointsInvNo.isNotEmpty
                        ? "${AppLocalizations.of(context).t("invoice")}: ${tx.loyaltyPointsInvNo}"
                        : AppLocalizations.of(context).t("transaction"),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${AppLocalizations.of(context).t("date")}: ${tx.loyaltyPointsDate}",
                  ),
                  trailing: Text(
                    "${isAdded ? '+' : '-'} ${points.toStringAsFixed(2)} ${AppLocalizations.of(context).t("pts")}",
                    style: TextStyle(
                      color: isAdded ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: pageNumber > 1
                  ? () {
                      setState(() {
                        pageNumber--;
                        _futureHistory = _controller.fetchLoyaltyHistory(
                          pageNumber: pageNumber,
                          pageSize: pageSize,
                        );
                      });
                    }
                  : null,
              child: Text(
                AppLocalizations.of(context).t("previous"),
              ),
            ),
            Text(
              "${AppLocalizations.of(context).t("page")} $pageNumber",
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  pageNumber++;
                  _futureHistory = _controller.fetchLoyaltyHistory(
                    pageNumber: pageNumber,
                    pageSize: pageSize,
                  );
                });
              },
              child: Text(
                AppLocalizations.of(context).t("next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
