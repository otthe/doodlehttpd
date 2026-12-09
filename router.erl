-module(router).
-compile(export_all).

%https://www.erlang.org/doc/system/design_principles.html

%https://github.com/tsujigiri/axiom

% to call from other module:
% apply(Module, handle, [Method, Path, Req]).

main() ->
    server:start([?MODULE, some_other_module]).

handle(get, [<<"/home">>], _Req) ->
    <<"Hello from /home route!">>;
handle(get, [<<"/contact">>], _Req) ->
    <<"Contact page">>;
handle(get, [<<"/users/">>, id], _Req) ->
    json:encode(<<"some user data!">>);
handle(_, _, _) ->
    <<"404">>.
