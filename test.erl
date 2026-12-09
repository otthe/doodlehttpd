-module(test).
-compile(export_all).

%apply(Module, handle, [Method, Path, Req]).

say() ->
    "Hello!".

main() ->
    ?MODULE:say().