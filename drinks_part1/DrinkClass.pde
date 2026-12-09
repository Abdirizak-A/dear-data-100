class Drink {
  String date;
  String drink;
  String size;
  String temp;
  String location;
  String time;
  int rating;

  float x;
  float y;
  float glassWidth;
  float glassHeight;
  float[] bubbleX;
  float[] bubbleY;

  Drink(String drinkDate, String drinkName, String drinkSize, String drinkTemp, String drinkLocation, String drinkTime, int drinkRating) {

    date = drinkDate;
    drink = drinkName;
    size = drinkSize;
    temp = drinkTemp;
    location = drinkLocation;
    time = drinkTime;
    rating = drinkRating;
    setSize();
    setBubbles();

    x = 200;
    y = 200;
  }
  void drawGlass() {
    
    stroke(4);
    line(x - glassWidth/2, y - glassHeight, x - (glassWidth*0.75) / 2, y);
    line(x - (glassWidth*0.75) / 2, y, x + (glassWidth*0.75) / 2, y);
    line(x + glassWidth/2, y - glassHeight, x + (glassWidth*0.75) / 2, y);
  }
  void drawLiquid() {
    noStroke();
    if (drink.equals("Coffee"))
    {
      fill(165, 117, 65);
    } 
    else if(drink.equals("Tea")){
      fill(180, 145, 98);
    }
    else if (drink.contains("Choc"))
    {
      fill(82, 59, 16);
    } else if (drink.equals("Water"))
    {
      fill(173, 246, 252);
    } else if (drink.contains("Orange") || (drink.contains("Mango")))
    {
      fill(252, 174, 15);
    } else
    {
      fill(222, 29, 42);
    }
    quad(x - (glassWidth * 0.925) / 2, y - glassHeight * 0.7, x + (glassWidth * 0.925) / 2, y - glassHeight * 0.7, x + (glassWidth*0.75)/2, y, x - (glassWidth*0.75) / 2, y);
  }
  void setSize() {
    if (size.equals("Small"))
    {
      glassWidth = 40;
      glassHeight = 60;
    } else if (size.equals("Medium"))
    {
      glassWidth = 60;
      glassHeight = 90;
    } else
    {
      glassWidth = 80;
      glassHeight = 120;
    }
    glassWidth *= 0.4;
    glassHeight *= 0.4;
  }
  void drawTemp() {
    if (temp.equals("Hot")) {
      noFill();
      stroke(0);
      bezier(x, y - glassHeight,
        x - (glassWidth*0.2), y - glassHeight - (glassHeight*0.1),
        x + (glassWidth*0.2), y - glassHeight - (glassHeight*0.2),
        x, y - glassHeight - (glassHeight*0.3));

      bezier(x - glassWidth*0.3, y - glassHeight,
        x - (glassWidth*0.5), y - glassHeight - (glassHeight*0.1),
        x - (glassWidth*0.1), y - glassHeight - (glassHeight*0.2),
        x - glassWidth*0.3, y - glassHeight - (glassHeight*0.3));

      bezier(x + glassWidth*0.3, y - glassHeight,
        x + (glassWidth*0.1), y - glassHeight - (glassHeight*0.1),
        x + (glassWidth*0.5), y - glassHeight - (glassHeight*0.2),
        x + glassWidth*0.3, y - glassHeight - (glassHeight*0.3));
    } else if (temp.equals("Cold")) {
      float snowX = x;
      float snowY = y - glassHeight - (glassHeight*0.2) ;
      float snowRadius = glassHeight * 0.15;
      float offsetX = snowRadius* 0.866;
      float offsetY = snowRadius * 0.5;
      stroke(0);
      line(snowX, snowY - snowRadius, snowX, snowY + snowRadius);
      line(snowX - offsetX, snowY - offsetY, snowX + offsetX, snowY + offsetY);
      line(snowX - offsetX, snowY + offsetY, snowX + offsetX, snowY - offsetY);
    }
  }

  void drawRating() {
    if (rating <= 0) {
      return;
    }
    float  bubbleDiameter = glassWidth*0.1;

    noFill();
    stroke(255);
    strokeWeight(1);
    for (int i = 0; i < rating; i++) {
      circle(x + bubbleX[i], y + bubbleY[i], bubbleDiameter);
    }
  }


  void setBubbles() {
    if (rating <= 0) {
      return;
    }
    bubbleX = new float[rating];
    bubbleY = new float[rating];
    float  bubbleDiameter = glassWidth*0.1;
    float bubbleRadius = bubbleDiameter/2;
    float minX =  - (glassWidth*0.75)/2 + bubbleRadius;
    float maxX =  + (glassWidth*0.75) /2 - bubbleRadius;
    float minY =  - (glassHeight*0.7) + bubbleRadius;
    float maxY =  - bubbleRadius;



    for (int i = 0; i < rating; i++) {
      boolean overlapping = true;
      int attempts = 0;
      while (overlapping && attempts < 100) {
        float newX = random(minX, maxX);
        float newY = random(minY, maxY);

        overlapping = false;

        for (int j = 0; j < i; j++) {
          float distance = dist(newX, newY, bubbleX[j], bubbleY[j]);

          if (distance < bubbleDiameter + 1) {
            overlapping = true;
            break;
          }
        }
        if (!overlapping) {
          bubbleX[i] = newX;
          bubbleY[i] = newY;
        }
        attempts++;
      }
    }
  }
  int hourToMinutes() {
    String[] timeParts = split(time, ":");
    int hours = int(timeParts[0]) * 60;
    int minutes = int(timeParts[1]);
    return hours + minutes;
  }
  int dateToDays() {
    String[] dateParts = split(date, "-");
    int day = int(dateParts[0]);
    String month = dateParts[1];
    if (month.equals("Oct"))
    {
      return day - 29;
    } else
    {
      return day + 2;
    }
  }
  int totalMinutes() {
    return (dateToDays() * 1440) + hourToMinutes();
  }
  boolean overlaps(Drink other){
  float distanceX = abs(x - other.x);
  float minDistanceX = glassWidth/2 + other.glassWidth/2 + 1;
  
  float top = y - glassHeight*1.35;
  float bottom = y;
  float otherTop = other.y - other.glassHeight*1.35;
  float otherBottom = other.y;
  
  boolean verticalOverlap = top < otherBottom && bottom > otherTop;
  boolean horizontalOverlap = minDistanceX > distanceX;
  return verticalOverlap && horizontalOverlap;
  }
  boolean isHovered() {
    float left = x-glassWidth/2;
    float right = x + glassWidth/2;
    float top = y - glassHeight;
    float bottom = y;
    if (mouseX >= left && mouseX <= right && mouseY >= top && mouseY <= bottom) {
      return true;
    }
    else {
      return false;
    }
  
  }
  void drawToolTip(){
    pushStyle();
    float tooltipX = mouseX +15;
    float tooltipY = mouseY +15;
    float tooltipWidth = 200;
    float tooltipHeight = 150;
    if (tooltipX + tooltipWidth > width){
      tooltipX = mouseX - tooltipWidth -15;
    }
    if (tooltipY + tooltipHeight> graphHeight - bottomMargin){
      tooltipY = mouseY - tooltipHeight - 15;
    }
    fill(255);
    stroke(62, 45, 7);
    strokeWeight(1);
    rect(tooltipX, tooltipY, tooltipWidth, tooltipHeight, 5);
    fill(62, 45, 7);
    textAlign(LEFT, TOP);
    textSize(16);
    
    text(drink, tooltipX +10, tooltipY + 10);
    textSize(12);
    text(date, tooltipX + 10, tooltipY + 35);
    text(time, tooltipX + 10, tooltipY + 52);
    text(location, tooltipX+10, tooltipY + 69);
    text(size, tooltipX +10, tooltipY + 86);
    text(temp, tooltipX + 10, tooltipY + 103);
    text(rating, tooltipX + 10, tooltipY + 120);
    
    popStyle();
  
  
}

}
