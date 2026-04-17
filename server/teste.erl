-module(teste).
-export([start/0]).

start() ->
    {ok, ListenSocket} = gen_tcp:listen(12345, [list, {packet, line}, {active, false}, {reuseaddr, true}]),
    io:format("Servidor Erlang a escutar na porta 12345...~n"),

    {ok, Socket} = gen_tcp:accept(ListenSocket),
    io:format("Cliente Java ligou-se com sucesso!~n"),

    case gen_tcp:recv(Socket, 0) of
        {ok, Mensagem} ->
            io:format("Recebi do Java: ~s", [Mensagem]),
            
            % 1. Partimos a mensagem pelos símbolos "|" e "\n"
            % Exemplo: "LOGIN|rita|123\n" vira uma lista ["LOGIN", "rita", "123"]
            Partes = string:tokens(Mensagem, "|\r\n"),
            
            % 2. Vemos qual é a primeira palavra (o Tipo)
            case hd(Partes) of
                "LOGIN" ->
                    gen_tcp:send(Socket, "LOGIN_OK\n"),
                    io:format("Enviei 'LOGIN_OK' de volta para o Java!~n");
                "REGISTER" ->
                    gen_tcp:send(Socket, "REGISTER_OK\n"),
                    io:format("Enviei 'REGISTER_OK' de volta para o Java!~n");
                _ ->
                    gen_tcp:send(Socket, "ERRO|Comando Desconhecido\n"),
                    io:format("Comando desconhecido.~n")
            end;

        {error, closed} ->
            io:format("O cliente fechou a ligacao.~n");
        {error, Reason} ->
            io:format("Erro ao receber: ~p~n", [Reason])
    end,

    gen_tcp:close(Socket),
    gen_tcp:close(ListenSocket),
    io:format("Servidor de teste terminado.~n").