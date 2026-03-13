import 'package:expense_tracker/datetime/date_time_helper.dart';
import 'package:expense_tracker/models/expense_item.dart';
import 'package:flutter/cupertino.dart';

class ExpenseData extends ChangeNotifier{

  // list of All expense
  List<ExpenseItem> overallExpenseList = [];

  //get expense list
  List<ExpenseItem> getAllExpenseList(){
    return overallExpenseList;
  }

  //add new expense
void addNewExpense(ExpenseItem newExpense){
    overallExpenseList.add(newExpense);

    notifyListeners();
}

  //delete expense
void deleteExpense(ExpenseItem expense){
    overallExpenseList.remove(expense);

    notifyListeners();
}

  // get weekday (mon ,tue , etc) from a dateTime object
  String getDayName(DateTime dateTime){
    switch(dateTime.weekday){
      case 1: return 'Mon';
      case 2: return 'Tue';
      case 3: return 'Wed';
      case 4: return 'Thu';
      case 5: return 'Fri';
      case 6: return 'Sat';
      case 7: return 'Sun';
      default: return '';
    }
  }

  //get the date for start of the week ( sunday )
  DateTime startOfWeekDate(){
    DateTime? startOfWeek;

    // get today date
    DateTime today = DateTime.now();

    // go backwards from today to find sunday
    for (int i = 0; i < 7; i++){
        if(getDayName(today.subtract(Duration(days: i))) == 'Sun'){
          startOfWeek = today.subtract(Duration(days :i));
        }
    }

    return startOfWeek!;
  }
  /*

  convert overall list of expense into daily expense summary

  e.g.

  overallExpenseList =
  [
  [where u spent , date , how much u spent]

  [food , 10/02/2026, 1500 Rs]
  [mobile recharge , 11/02/2026, 190 Rs]
  [cloths , 12/02/2026, 1500 Rs]
  ]

  ->
  DailyExpenseSummary =
  [
    [date : total spediture on that date]




  ]
  */
  Map<String, double> caculateDailyExpenseSummary(){
    Map<String, double> dailyExpenseSummary ={
      //date (ddmmyyyy) : amountTotalForDay
    };

    for (var expense in overallExpenseList){
      String date = convertDateTimeToString(expense.dateTime);
      double amount = double.parse(expense.amount);

      if (dailyExpenseSummary.containsKey(date)){
        double currentAmount = dailyExpenseSummary[date]!;
        currentAmount += amount;
        dailyExpenseSummary[date] = currentAmount;
      }else{
        dailyExpenseSummary.addAll({date :amount});
      }
    }

    return dailyExpenseSummary;
  }
}