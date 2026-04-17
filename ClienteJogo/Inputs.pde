void mousePressed() {
  if (estadoAtual == 0) {
    // 1. Verifica se clicou num dos campos de texto (User ou Pass)
    if (mouseX > width/2f - 125 && mouseX < width/2f + 125 && mouseY > 200 && mouseY < 240) {
      campoAtivo = 1; // Ativa Username
    } 
    else if (mouseX > width/2f - 125 && mouseX < width/2f + 125 && mouseY > 290 && mouseY < 330) {
      campoAtivo = 2; // Ativa Password
    } 
    else {
      campoAtivo = 0; // Desativa tudo
    }

    // 2. Verifica se clicou no botão LOGIN
    if (mouseX > width/2f - 130 && mouseX < width/2f - 10 && mouseY > 380 && mouseY < 430) {
      enviarDados("LOGIN");
    }
    
    // 3. Verifica se clicou no botão REGISTAR
    if (mouseX > width/2f + 10 && mouseX < width/2f + 130 && mouseY > 380 && mouseY < 430) {
      enviarDados("REGISTER");
    }
  }
}

void keyPressed() {
  if (estadoAtual == 0) {
    mensagemErro = ""; // Limpa os erros quando o utilizador começa a escrever
    
    if (campoAtivo == 1) { // A escrever no Username
      if (keyCode == BACKSPACE && username.length() > 0) {
        username = username.substring(0, username.length() - 1);
      } else if (key >= ' ' && key <= '~') {
        username += key;
      }
    } 
    else if (campoAtivo == 2) { // A escrever na Password
      if (keyCode == BACKSPACE && password.length() > 0) {
        password = password.substring(0, password.length() - 1);
      } else if (key >= ' ' && key <= '~') {
        password += key;
      }
    }
  }
}
