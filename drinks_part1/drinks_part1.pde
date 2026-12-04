Table drinks;
ArrayList<Drink> drinkList = new ArrayList<Drink>();
ArrayList<String> locations = new ArrayList<String>();
float leftMargin = 150;
float rightMargin = 50;
float topMargin = 100;
float bottomMargin = 150;
float graphHeight = 3000;
float scrollY = 0;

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
    } else
    {
      rating = row.getInt("Rating/10");
    }

    Drink newDrink = new Drink(date, drink, size, temp, location, time, rating);

    drinkList.add(newDrink);
    if (!locations.contains(location)) {
      locations.add(location);
    }
  }
  println("Objects created: " + drinkList.size());
  println(locations);
  println(locations.size());
  size(1400, 900);
  float graphWidth = width - leftMargin - rightMargin;
  float columnWidth = graphWidth / locations.size();
  for ( Drink d : drinkList) {
    int locationIndex = locations.indexOf(d.location);
    d.x = leftMargin + (locationIndex*columnWidth) + columnWidth/2;
  }
  int minTime = drinkList.get(0).totalMinutes();
  int maxTime = drinkList.get(drinkList.size()-1).totalMinutes();
  for (Drink d : drinkList) {
    d.y = map(d.totalMinutes(), minTime, maxTime, topMargin + 81, graphHeight - bottomMargin);
  }
  positionOfDrinks();
}
void draw() {
  background(255);
  pushMatrix();
  translate(0, -scrollY);

  for (Drink d : drinkList) {

    d.drawLiquid();
    d.drawGlass();
    d.drawTemp();
    d.drawRating();
  }
  popMatrix();
}
void mouseWheel(MouseEvent event) {
  float scroll = event.getCount();
  scrollY += scroll*100;
  scrollY = constrain(scrollY, 0, graphHeight - height);
}

void positionOfDrinks() {
  float[] offsets = {0, -35, 35};
  for (int i = 0; i < drinkList.size(); i++) {
    Drink d = drinkList.get(i);
    float originalX = d.x;
    for (float offset : offsets) {
      d.x = originalX + offset;
      boolean overlapping = false;

      for (int j=0; j<i; j++) {
        Drink other = drinkList.get(j);
        if (d.overlaps(other)) {
          overlapping = true;
          break;
        }
      }
      if (!overlapping) {
        break;
      }
    }
  }
}
