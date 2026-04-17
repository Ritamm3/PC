void desenharMenu() {
  background(40, 45, 60);
  
  fill(255);
  textSize(40);
  textAlign(CENTER, CENTER);
  text("JOGO CONCORRENTE", width / 2f, 100);

  // --- Campo Username ---
  fill(255); textSize(16); text("Username:", width / 2f, 180);
  if (campoAtivo == 1) stroke(100, 200, 100); else noStroke();
  fill(255); rect(width / 2f - 125, 200, 250, 40, 5); 
  fill(0); textAlign(LEFT, CENTER);
  text(username + (campoAtivo == 1 && frameCount % 60 < 30 ? "|" : ""), width / 2f - 115, 218);

  // --- Campo Password ---
  textAlign(CENTER, CENTER); fill(255); text("Password:", width / 2f, 270);
  if (campoAtivo == 2) stroke(100, 200, 100); else noStroke();
  fill(255); rect(width / 2f - 125, 290, 250, 40, 5);
  String passEscondida = "";
  for (int i = 0; i < password.length(); i++) passEscondida += "*";
  fill(0); textAlign(LEFT, CENTER);
  text(passEscondida + (campoAtivo == 2 && frameCount % 60 < 30 ? "|" : ""), width / 2f - 115, 308);

  // --- BOTÕES ---
  noStroke();
  float yBotoes = 380;
  float largBotoes = 120;

  // Botão LOGIN (Verde)
  float xLogin = width / 2f - 130;
  if (mouseX > xLogin && mouseX < xLogin + largBotoes && mouseY > yBotoes && mouseY < yBotoes + 50) fill(100, 200, 100); 
  else fill(50, 150, 50);
  rect(xLogin, yBotoes, largBotoes, 50, 10);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("LOGIN", xLogin + largBotoes/2, yBotoes + 25);

  // Botão REGISTAR (Azul)
  float xRegistar = width / 2f + 10;
  if (mouseX > xRegistar && mouseX < xRegistar + largBotoes && mouseY > yBotoes && mouseY < yBotoes + 50) fill(100, 150, 255); 
  else fill(50, 80, 200);
  rect(xRegistar, yBotoes, largBotoes, 50, 10);
  fill(255);
  text("REGISTAR", xRegistar + largBotoes/2, yBotoes + 25);

  // --- Mensagens de Erro ---
  if (!mensagemErro.equals("")) {
    fill(255, 100, 100);
    textSize(14);
    text(mensagemErro, width / 2f, 480);
  }
}

void desenharSucesso() {
  background(220);
  fill(0);
  textSize(30);
  textAlign(CENTER, CENTER);
  text("LIGADO AO SERVIDOR!\nBem-vindo(a), " + username, width / 2f, height / 2f);
}
