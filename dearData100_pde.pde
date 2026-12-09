
class Player {
  String name;
  String club;
  String position;
  int number;
  color clubColour;

  Player(String n, String c, String p, int num, color col) {
    name = n;
    club = c;
    position = p;
    number = num;
    clubColour = col;
  }
}

Player[] players = new Player[100];

void setup() {
  size(1100, 800);
  textSize(16);
  noStroke();
  rectMode(CENTER);
  loadPlayers();
  shufflePlayers();
}

void draw() {
  background(20, 20, 40);
  fill(255);
  textSize(32);
  text("PREMIER LEAGUE 100", 30, 45);
  textSize(16);
  text("2026/27 Season - 20 Clubs - 100 Players", 30, 75);

  int selected = -1;

  for (int i = 0; i < players.length; i++) {
    int x = 55 + (i % 10) * 70;
    int y = 130 + (i / 10) * 65;

    fill(players[i].clubColour);
    drawShape(players[i].position, x, y);

    if (dist(mouseX, mouseY, x, y) < 27) {
      selected = i;
    }
  }

  showDetails(selected);

  fill(255);
  textSize(14);
  text("Hover over a shape to discover the player.", 30, 770);
}

void drawShape(String position, int x, int y) {

  if (position.equals("Midfielder")) {
    circle(x, y, 44);

  } else if (position.equals("Defender")) {
    rect(x, y, 44, 44);

  } else if (position.equals("Forward")) {
    triangle(x, y-25, x-25, y+22, x+25, y+22);

  } else if (position.equals("Goalkeeper")) {
    quad(x, y-25, x+25, y, x, y+25, x-25, y);
  }
}

void showDetails(int selected) {
  fill(40, 40, 65);
  rect(910, 410, 340, 600);

  fill(255);
  textSize(22);
  text("PLAYER DETAILS", 760, 145);
  textSize(18);

  if (selected >= 0) {
    text(players[selected].name, 760, 195);
    text(players[selected].club, 760, 230);
    text(players[selected].position, 760, 265);
    text("Shirt number: " + players[selected].number, 760, 300);

  } else {
    text("Hover over a player", 760, 195);
    text("to reveal information.", 760, 225);
  }

  text("POSITION KEY", 760, 370);

  fill(200);
  circle(780, 410, 24);
  rect(780, 455, 24, 24);
  triangle(780, 485, 766, 510, 794, 510);
  quad(780, 530, 794, 544, 780, 558, 766, 544);

  fill(255);
  text("Midfielder", 810, 416);
  text("Defender", 810, 461);
  text("Forward", 810, 506);
  text("Goalkeeper", 810, 550);
}

void loadPlayers() {

  players[0] = new Player("David Raya", "Arsenal", "Goalkeeper", 1, color(230, 30, 45));
  players[1] = new Player("William Saliba", "Arsenal", "Defender", 2, color(230, 30, 45));
  players[2] = new Player("Declan Rice", "Arsenal", "Midfielder", 41, color(230, 30, 45));
  players[3] = new Player("Eberechi Eze", "Arsenal", "Midfielder", 10, color(230, 30, 45));
  players[4] = new Player("Bukayo Saka", "Arsenal", "Forward", 7, color(230, 30, 45));

  players[5] = new Player("Zion Suzuki", "Aston Villa", "Goalkeeper", 1, color(149, 55, 85));
  players[6] = new Player("Matty Cash", "Aston Villa", "Defender", 2, color(149, 55, 85));
  players[7] = new Player("John McGinn", "Aston Villa", "Midfielder", 7, color(149, 55, 85));
  players[8] = new Player("Alejandro Garnacho", "Aston Villa", "Forward", 17, color(149, 55, 85));
  players[9] = new Player("Nicolas Jackson", "Aston Villa", "Forward", 11, color(149, 55, 85));

  players[10] = new Player("Djordje Petrovic", "Bournemouth", "Goalkeeper", 1, color(200, 25, 45));
  players[11] = new Player("James Hill", "Bournemouth", "Defender", 5, color(200, 25, 45));
  players[12] = new Player("Lewis Cook", "Bournemouth", "Midfielder", 4, color(200, 25, 45));
  players[13] = new Player("Alex Scott", "Bournemouth", "Midfielder", 8, color(200, 25, 45));
  players[14] = new Player("Evanilson", "Bournemouth", "Forward", 9, color(200, 25, 45));

  players[15] = new Player("Caoimhin Kelleher", "Brentford", "Goalkeeper", 1, color(220, 45, 50));
  players[16] = new Player("Nathan Collins", "Brentford", "Defender", 22, color(220, 45, 50));
  players[17] = new Player("Mathias Jensen", "Brentford", "Midfielder", 8, color(220, 45, 50));
  players[18] = new Player("Kevin Schade", "Brentford", "Forward", 7, color(220, 45, 50));
  players[19] = new Player("Igor Thiago", "Brentford", "Forward", 9, color(220, 45, 50));

  players[20] = new Player("Bart Verbruggen", "Brighton", "Goalkeeper", 1, color(40, 130, 230));
  players[21] = new Player("Lewis Dunk", "Brighton", "Defender", 5, color(40, 130, 230));
  players[22] = new Player("Pascal Gross", "Brighton", "Midfielder", 13, color(40, 130, 230));
  players[23] = new Player("Kaoru Mitoma", "Brighton", "Forward", 7, color(40, 130, 230));
  players[24] = new Player("Yankuba Minteh", "Brighton", "Forward", 11, color(40, 130, 230));

  players[25] = new Player("Emiliano Martinez", "Chelsea", "Goalkeeper", 1, color(0, 80, 255));
  players[26] = new Player("Reece James", "Chelsea", "Defender", 24, color(0, 80, 255));
  players[27] = new Player("Cole Palmer", "Chelsea", "Midfielder", 10, color(0, 80, 255));
  players[28] = new Player("Moises Caicedo", "Chelsea", "Midfielder", 25, color(0, 80, 255));
  players[29] = new Player("Joao Pedro", "Chelsea", "Forward", 9, color(0, 80, 255));

  players[30] = new Player("Carl Rushworth", "Coventry City", "Goalkeeper", 19, color(100, 190, 240));
  players[31] = new Player("Bobby Thomas", "Coventry City", "Defender", 4, color(100, 190, 240));
  players[32] = new Player("Matt Grimes", "Coventry City", "Midfielder", 6, color(100, 190, 240));
  players[33] = new Player("Jack Rudoni", "Coventry City", "Midfielder", 5, color(100, 190, 240));
  players[34] = new Player("Haji Wright", "Coventry City", "Forward", 11, color(100, 190, 240));

  players[35] = new Player("Dean Henderson", "Crystal Palace", "Goalkeeper", 1, color(45, 95, 195));
  players[36] = new Player("Tyrick Mitchell", "Crystal Palace", "Defender", 3, color(45, 95, 195));
  players[37] = new Player("Adam Wharton", "Crystal Palace", "Midfielder", 20, color(45, 95, 195));
  players[38] = new Player("Ismaila Sarr", "Crystal Palace", "Forward", 7, color(45, 95, 195));
  players[39] = new Player("Jean-Philippe Mateta", "Crystal Palace", "Forward", 14, color(45, 95, 195));

  players[40] = new Player("Jordan Pickford", "Everton", "Goalkeeper", 1, color(25, 75, 210));
  players[41] = new Player("James Tarkowski", "Everton", "Defender", 6, color(25, 75, 210));
  players[42] = new Player("Jarrad Branthwaite", "Everton", "Defender", 4, color(25, 75, 210));
  players[43] = new Player("James Garner", "Everton", "Midfielder", 37, color(25, 75, 210));
  players[44] = new Player("Jack Grealish", "Everton", "Forward", 10, color(25, 75, 210));

  players[45] = new Player("Bernd Leno", "Fulham", "Goalkeeper", 1, color(235, 235, 235));
  players[46] = new Player("Antonee Robinson", "Fulham", "Defender", 33, color(235, 235, 235));
  players[47] = new Player("Sander Berge", "Fulham", "Midfielder", 16, color(235, 235, 235));
  players[48] = new Player("Emile Smith Rowe", "Fulham", "Midfielder", 32, color(235, 235, 235));
  players[49] = new Player("Rodrigo Muniz", "Fulham", "Forward", 9, color(235, 235, 235));

  players[50] = new Player("Jack Butland", "Hull City", "Goalkeeper", 1, color(245, 160, 30));
  players[51] = new Player("Lewie Coyle", "Hull City", "Defender", 2, color(245, 160, 30));
  players[52] = new Player("Regan Slater", "Hull City", "Midfielder", 27, color(245, 160, 30));
  players[53] = new Player("Sorba Thomas", "Hull City", "Forward", 7, color(245, 160, 30));
  players[54] = new Player("Oliver McBurnie", "Hull City", "Forward", 9, color(245, 160, 30));

  players[55] = new Player("Alex Palmer", "Ipswich Town", "Goalkeeper", 1, color(65, 110, 200));
  players[56] = new Player("Leif Davis", "Ipswich Town", "Defender", 3, color(65, 110, 200));
  players[57] = new Player("Jack Taylor", "Ipswich Town", "Midfielder", 14, color(65, 110, 200));
  players[58] = new Player("Jack Clarke", "Ipswich Town", "Forward", 47, color(65, 110, 200));
  players[59] = new Player("Jaden Philogene", "Ipswich Town", "Forward", 11, color(65, 110, 200));

  players[60] = new Player("James Trafford", "Leeds United", "Goalkeeper", 1, color(245, 235, 190));
  players[61] = new Player("Joe Rodon", "Leeds United", "Defender", 6, color(245, 235, 190));
  players[62] = new Player("Ethan Ampadu", "Leeds United", "Midfielder", 4, color(245, 235, 190));
  players[63] = new Player("Daniel James", "Leeds United", "Forward", 7, color(245, 235, 190));
  players[64] = new Player("Dominic Calvert-Lewin", "Leeds United", "Forward", 9, color(245, 235, 190));

  players[65] = new Player("Alisson Becker", "Liverpool", "Goalkeeper", 1, color(200, 20, 55));
  players[66] = new Player("Virgil van Dijk", "Liverpool", "Defender", 4, color(200, 20, 55));
  players[67] = new Player("Florian Wirtz", "Liverpool", "Midfielder", 7, color(200, 20, 55));
  players[68] = new Player("Alexis Mac Allister", "Liverpool", "Midfielder", 10, color(200, 20, 55));
  players[69] = new Player("Alexander Isak", "Liverpool", "Forward", 9, color(200, 20, 55));

  players[70] = new Player("Gianluigi Donnarumma", "Manchester City", "Goalkeeper", 1, color(120, 200, 255));
  players[71] = new Player("Marc Guehi", "Manchester City", "Defender", 6, color(120, 200, 255));
  players[72] = new Player("Enzo Fernandez", "Manchester City", "Midfielder", 17, color(120, 200, 255));
  players[73] = new Player("Antoine Semenyo", "Manchester City", "Forward", 42, color(120, 200, 255));
  players[74] = new Player("Erling Haaland", "Manchester City", "Forward", 9, color(120, 200, 255));

  players[75] = new Player("Senne Lammens", "Manchester United", "Goalkeeper", 1, color(225, 35, 35));
  players[76] = new Player("Lisandro Martinez", "Manchester United", "Defender", 6, color(225, 35, 35));
  players[77] = new Player("Bruno Fernandes", "Manchester United", "Midfielder", 8, color(225, 35, 35));
  players[78] = new Player("Bryan Mbeumo", "Manchester United", "Forward", 19, color(225, 35, 35));
  players[79] = new Player("Benjamin Sesko", "Manchester United", "Forward", 30, color(225, 35, 35));

  players[80] = new Player("Nick Pope", "Newcastle United", "Goalkeeper", 1, color(180, 180, 190));
  players[81] = new Player("Lewis Hall", "Newcastle United", "Defender", 3, color(180, 180, 190));
  players[82] = new Player("Joelinton", "Newcastle United", "Midfielder", 7, color(180, 180, 190));
  players[83] = new Player("Anthony Elanga", "Newcastle United", "Forward", 19, color(180, 180, 190));
  players[84] = new Player("Yoane Wissa", "Newcastle United", "Forward", 9, color(180, 180, 190));

  players[85] = new Player("Matz Sels", "Nottingham Forest", "Goalkeeper", 26, color(245, 40, 60));
  players[86] = new Player("Murillo", "Nottingham Forest", "Defender", 5, color(245, 40, 60));
  players[87] = new Player("Morgan Gibbs-White", "Nottingham Forest", "Midfielder", 10, color(245, 40, 60));
  players[88] = new Player("Callum Hudson-Odoi", "Nottingham Forest", "Forward", 7, color(245, 40, 60));
  players[89] = new Player("Liam Delap", "Nottingham Forest", "Forward", 19, color(245, 40, 60));

  players[90] = new Player("Robin Roefs", "Sunderland", "Goalkeeper", 22, color(210, 60, 70));
  players[91] = new Player("Dan Ballard", "Sunderland", "Defender", 5, color(210, 60, 70));
  players[92] = new Player("Granit Xhaka", "Sunderland", "Midfielder", 34, color(210, 60, 70));
  players[93] = new Player("Chris Rigg", "Sunderland", "Midfielder", 11, color(210, 60, 70));
  players[94] = new Player("Brian Brobbey", "Sunderland", "Forward", 9, color(210, 60, 70));

  players[95] = new Player("Antonin Kinsky", "Tottenham", "Goalkeeper", 31, color(220, 225, 250));
  players[96] = new Player("Micky van de Ven", "Tottenham", "Defender", 37, color(220, 225, 250));
  players[97] = new Player("James Maddison", "Tottenham", "Midfielder", 10, color(220, 225, 250));
  players[98] = new Player("Mohammed Kudus", "Tottenham", "Forward", 20, color(220, 225, 250));
  players[99] = new Player("Dominic Solanke", "Tottenham", "Forward", 19, color(220, 225, 250));
}

void shufflePlayers() {
  for (int i = 0; i < players.length; i++) {
    int r = int(random(players.length));

    Player temp = players[i];
    players[i] = players[r];
    players[r] = temp;
  }
}
