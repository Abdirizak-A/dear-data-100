Table drinks;
ArrayList<Drink> drinkList = new ArrayList<Drink>();

void setup() {
  drinks = loadTable ("drinksrecord.csv", "header");
  
  println("Rows loaded: " + drinks.getRowCount());
  println("Columns loaded: " + drinks.getColumnCount());


  for (TableRow row : drinks.rows()) {


    String date = row.getString("Date");
    String drink = row.getString("Drink");
    String size = row.getString("Size");
    String temp = row.getString("Temp");
    String location = row.getString("Location");
    String time = row.getString("Time");

    int rating;

    if (row.getString("Rating/10").equals("n/a")) {
      rating = -1;
    }
     else
    {
      rating = row.getInt("Rating/10");
    }

    Drink newDrink = new Drink(date, drink, size, temp, location, time, rating);

    drinkList.add(newDrink);
  }
  println("Objects created: " + drinkList.size());
  
  size(500, 400);
}
void draw() {
  background(255);
  drinkList.get(5).drawGlass();
  drinkList.get(5).drawLiquid();
  drinkList.get(5).drawTemp(); 
  drinkList.get(5).drawRating();
  

}
