import 'package:expense_tracker/components/expense_summary.dart';
import 'package:expense_tracker/components/expense_tile.dart';
import 'package:expense_tracker/data/expense_data.dart';
import 'package:expense_tracker/models/expense_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // text controllers
  final newExpenseNameController = TextEditingController();
  final newExpenseAmountController = TextEditingController();
  // add new expense
  void addNewExpense(){
    AlertDialog(
      title: Text('Add New Expense'),
        content: Column(
          mainAxisSize : MainAxisSize.min,
          children :[
            //expense Name
            TextField(
              controller: newExpenseNameController,
            ),

            //expense Amount
            TextField(
              controller: newExpenseAmountController,
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      actions: [
        //save button
        MaterialButton(onPressed: save, child: Text('save'),
        ),

        //cancel button
    MaterialButton(onPressed: cancel, child: Text('cancel'),
    ),
      ],
    );
  }
  // save
  void save(){
    // create new Expense
    ExpenseItem newExpense = ExpenseItem(
      name: newExpenseNameController.text, amount: newExpenseAmountController.text, dateTime: DateTime.now(),
    );
  Provider.of<ExpenseData>(context, listen: false).addNewExpense(newExpense);

  Navigator.pop(context);
  }

  // cancel
  void cancel(){
    Navigator.pop(context);
  }
  // clear controllers
  void clear(){
    newExpenseNameController.clear();
    newExpenseAmountController.clear();
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<ExpenseData>(
      builder: (context,value,child)=> Scaffold(
      backgroundColor: Colors.grey[333],
      floatingActionButton: FloatingActionButton(onPressed: addNewExpense,
      // child: const Icons(Icons.add),  //??
      backgroundColor: Colors.black,
      ),
      body: ListView(children: [
        //weekly summary
      ExpenseSummary(startOfWeek: value.startOfWeekDate(),

        const SizedBox(height: 22),
      ),
        //expense list
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: value.getAllExpenseList().length,
          itemBuilder: (context, index) =>
              ExpenseTile(name: value.getAllExpenseList()[index].name,
                amount: value.getAllExpenseList()[index].amount,
                dateTime: value.getAllExpenseList()[index].dateTime,
              ),
        ),
      ],

      )
      ),
    );
  }
}
