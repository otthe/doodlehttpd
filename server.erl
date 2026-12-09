-module(server).
-compile(export_all).

%https://www.erlang.org/doc/apps/kernel/gen_tcp.html

% todos:
%-------------
% worker for each connection
% keep-alive
% chunkify upcoming requests
% store client states

% start(Num,LPort) ->
%     case gen_tcp:listen(LPort,[{active, false},{packet,2}]) of
%         {ok, ListenSock} ->
%             persistent_term:put(server_socket, ListenSock),
%             start_servers(Num,ListenSock),
%             {ok, Port} = inet:port(ListenSock),
%             Port;
%         {error,Reason} ->
%             {error,Reason}
%     end.

% start_servers(0,_) ->
%     ok;
% start_servers(Num,LS) ->
%     io:format("Listen sock: ~p~n", [LS]),
%     Pid = spawn(?MODULE,server,[LS]),
%     io:format("Server PID: ~p ~n", [Pid]),
%     start_servers(Num-1,LS).

server(LS) ->
    case gen_tcp:accept(LS) of
        {ok,S} ->
            loop(S),
            server(LS);
        Other ->
            io:format("accept returned ~w - goodbye!~n",[Other]),
            ok
    end.

process(Data) ->
    io:format("Data: ~p~n", [Data]),
    <<"Sending you answer!">>.

loop(S) ->
    inet:setopts(S,[{active,once}]),
    receive
        {tcp,S,Data} ->
            Answer = process(Data),
            gen_tcp:send(S,Answer),
            loop(S);
        {tcp_closed,S} ->
            io:format("Socket ~w closed [~w]~n",[S,self()]),
            ok
    end.

listen(LPort) ->


main() ->
    LPort = 5678,
    case gen_tcp:listen(LPort,[{active, false},{packet,2}]) of
        {ok, ListenSock} ->
            persistent_term:put(server_socket, ListenSock),
            % start_servers(Num,ListenSock),
            spawn(?MODULE,server,[LS]),
            {ok, Port} = inet:port(ListenSock),
            Port;
        {error,Reason} ->
            {error,Reason}
    end.


stop() ->
    case persistent_term:get(server_socket, undefined) of
        undefined ->
            io:format("Server is not running~n"),
            ok;
        ListenSock ->
            gen_tcp:close(ListenSock),
            persistent_term:erase(server_socket),
            io:format("Server stopped. Port released.~n"),
            ok
    end.
