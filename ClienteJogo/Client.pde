void enviarDados(String tipo) {
  if (username.equals("") || password.length() < 3) {
    mensagemErro = "Dados inválidos!";
    return;
  }
  
  try {
    Socket socket = new Socket("127.0.0.1", 12345);
    PrintWriter out = new PrintWriter(socket.getOutputStream(), true);
    
    // Envia a mensagem para o Erlang
    out.println(tipo + "|" + username + "|" + password);
    
    // Criamos a thread com o novo nome da classe
    ConnectionServer ouvinte = new ConnectionServer(socket, this);
    ouvinte.start();
    
  } catch (Exception e) {
    mensagemErro = "Erro: Servidor Offline.";
  }
}

class ConnectionServer extends Thread {
  Socket socket;
  ClienteJogo app; 

  // Construtor atualizado com o novo nome
  public ConnectionServer(Socket socket, ClienteJogo app) {
    this.socket = socket;
    this.app = app;
  }

  public void run() {
    try {
      BufferedReader in = new BufferedReader(new InputStreamReader(socket.getInputStream()));
      String mensagem;
      
      while ((mensagem = in.readLine()) != null) {
        System.out.println("Erlang enviou: " + mensagem);
        
        if (mensagem.equals("LOGIN_OK") || mensagem.equals("REGISTER_OK")) {
          estadoAtual = 1; 
        } else if (mensagem.startsWith("ERRO|")) {
          estadoAtual = 0;
          mensagemErro = mensagem.split("\\|")[1];
        }
      }
    } catch (Exception e) {
      System.out.println("Conexão fechada.");
    }
  }
}
