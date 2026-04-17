import java.net.Socket;
import java.io.PrintWriter;
import java.io.BufferedReader;
import java.io.InputStreamReader;

int estadoAtual = 0; 
String username = "";
String password = "";
int campoAtivo = 0; 
String mensagemErro = "";

void setup() {
  size(800, 600);
  surface.setTitle("Cliente Jogo Concorrente");
}

void draw() {
  if (estadoAtual == 0) {
    desenharMenu();
  } else if (estadoAtual == 1) {
    desenharSucesso();
  }
}
