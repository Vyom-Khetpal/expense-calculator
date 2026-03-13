//convert a DateTime object into a String (ddmmyyyy)

String  convertDateTimeToString(DateTime dateTime){
  //day in format -> dd
  String day = dateTime.day.toString();
  if (day.length == 1 ){
    day = '0' + day;
  }

  //month in format -> mm
  String month = dateTime.month.toString();
  if (month.length == 1 ){
    month= '0' + day;
  }

  //year in format -> yyyy
  String year = dateTime.year.toString();

  String ddmmyyyy = day + month + year;

  return ddmmyyyy;

}
/*this is done because the DateTime format is like yyyy/mm/dd/hour/minutes/sec...
we dont need that

*/
