Table drinks;
ArrayList<Drink> drinkList = new ArrayList<Drink>();
ArrayList<String> locations = new ArrayList<String>();
float leftMargin = 100;
float rightMargin = 50;
float topMargin = 100;
float bottomMargin = 150;
float graphHeight = 900;

int locationCount[];
float columnWidth[];
float columnCentre[];
float graphWidth;
int minTime;
int maxTime;

PFont myFont;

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
  
  myFont = createFont("Times New Roman", 17);
  textFont(myFont);
  
  graphWidth = width - leftMargin - rightMargin;
  
  calculateColumns();
  for ( Drink d : drinkList) {
    int locationIndex = locations.indexOf(d.location);
    d.x = columnCentre[locationIndex];
  }
  minTime = drinkList.get(0).totalMinutes();
  maxTime = drinkList.get(drinkList.size()-1).totalMinutes();
  for (Drink d : drinkList) {
    d.y = map(d.totalMinutes(), minTime, maxTime, topMargin + 81, graphHeight - bottomMargin);
  }
  positionOfDrinks();
  
}
void draw() {
  background(250, 245, 235);
  drawTitle();
  drawColumnBoundary();
  drawLocationHeadings();
  drawDateAxis();

  for (Drink d : drinkList) {

    d.drawLiquid();
    d.drawGlass();
    d.drawTemp();
    d.drawRating();
    
  }
  for (Drink d : drinkList) {
  if (d.isHovered()) {
    d.drawToolTip();
    break;
  }
}
  
}
  



void positionOfDrinks() {
  //float[] offsets = {0, -35, 35};
  for (int i = 0; i < drinkList.size(); i++) {
    Drink d = drinkList.get(i);
    float originalX = d.x;
    int locationIndex = locations.indexOf(d.location);
    float availableWidth = columnWidth[locationIndex];
    float spacing = 35;
    int numberOfPosition = int(availableWidth/ spacing);
    float leftEdge = originalX - availableWidth/2;
    
    for (int k=0; k<numberOfPosition; k++) {
      d.x = leftEdge + k* spacing + spacing/2;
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
void calculateColumns() {
  locationCount = new int[locations.size()];
  columnWidth = new float [locations.size()];
  columnCentre = new float[locations.size()];
  for (Drink d : drinkList){
    int locationIndex = locations.indexOf(d.location);
    locationCount[locationIndex]++;
  }
  for(int i=0; i<locationCount.length; i++){
    println(locations.get(i) + ":" + locationCount[i]);
    
  }
  
  float minColumnWidth = 40;
  float remainingWidth = graphWidth - (minColumnWidth * 11);
  
  for (int i = 0; i < locationCount.length; i++){
    float proportions = float (locationCount[i]) / drinkList.size();
    columnWidth[i] = minColumnWidth + (remainingWidth*proportions);
  }
  float currentX = leftMargin;
  columnWidth[locations.indexOf("Home")] -= 200;
  columnWidth[locations.indexOf("TPL")] += 50; 
  columnWidth[locations.indexOf("Vicarage Road Stadium")] += 80; 
  columnWidth[locations.indexOf("Lebanon Grill")] += 35; 
  columnWidth[locations.indexOf("Uni")] += 35; 
    for (int i = 0; i < locationCount.length; i++){
    columnCentre[i] = currentX + (columnWidth[i]/2);
    currentX += columnWidth[i];
    
  }
}
void drawColumnBoundary() {
  stroke(200);
  strokeWeight(1);
  for (int i = 0; i < columnWidth.length; i++){
    float leftEdge = columnCentre[i] - columnWidth[i]/2;
    line(leftEdge, topMargin, leftEdge, graphHeight - bottomMargin);
  }
  line(width - rightMargin, topMargin, width - rightMargin, graphHeight - bottomMargin);
  
}
void drawLocationHeadings() {
  fill(0);
  textSize(12);
  textAlign(LEFT, CENTER);
  for (int i = 0; i<locations.size(); i++) {
    pushMatrix();
    translate(columnCentre[i], topMargin - 20);
    rotate(radians(-45));
    text(locations.get(i), 0, 0);
    popMatrix();
  }
}
void drawDateAxis() {
  pushStyle();
  stroke(200);
  strokeWeight(2);
  for(int t = 1440; t <= maxTime; t+=1440) {
    float y = map(t, minTime, maxTime, topMargin +81, graphHeight -bottomMargin);
    for (float x = leftMargin; x<= width - rightMargin; x += 12){
      point(x, y);
    }
  }
  popStyle();
  
}

void drawTitle(){
  pushStyle();
  fill(62, 45, 7);
  textAlign(LEFT, TOP);
  textSize(30);
  text("Sips In The Life", 30, 15);
  textSize(14);
  text("A record of 100 drinks", 30, 55);
  popStyle();
}
