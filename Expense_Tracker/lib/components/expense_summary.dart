import 'package:expense_tracker/bar%20graph/bar_graph.dart';
import 'package:expense_tracker/data/expense_data.dart';
import 'package:expense_tracker/datetime/date_time_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseSummary extends StatelessWidget{
  final DateTime startOfWeek;
  const ExpenseSummary({super.required DateTime startOfWeek, key,required this.startOfWeek});

  @override
  Widget build(BuildContext context) {
    // get ddmmyyy for each day of the week
    String sunday = convertDateTimeToString(startOfWeek.add(const Duration(days: 0)));
    String monday = convertDateTimeToString(startOfWeek.add(const Duration(days: 1)));
    String tuesday = convertDateTimeToString(startOfWeek.add(const Duration(days: 2)));
    String wednesday = convertDateTimeToString(startOfWeek.add(const Duration(days: 3)));
    String thursday = convertDateTimeToString(startOfWeek.add(const Duration(days: 4)));
    String friday = convertDateTimeToString(startOfWeek.add(const Duration(days: 5)));
    String saturday = convertDateTimeToString(startOfWeek.add(const Duration(days: 6)));
    return Consumer<ExpenseData>(
        builder: (context,value,child) => SizedBox(
      height:200,
          child: MyBarGraph(
              maxY: 100,
              sunAmount: value.caculateDailyExpenseSummary()[sunday] ?? 0,
              monAmount: value.caculateDailyExpenseSummary()[monday] ?? 0,
              tueAmount: value.caculateDailyExpenseSummary()[tuesday] ?? 0,
              wedAmount: value.caculateDailyExpenseSummary()[wednesday] ?? 0,
              thurAmount: value.caculateDailyExpenseSummary()[thursday] ?? 0,
              friAmount: value.caculateDailyExpenseSummary()[friday] ?? 0,
              satAmount: value.caculateDailyExpenseSummary()[saturday] ?? 0,
          ),
    ),
    );
  }
}
