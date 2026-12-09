-module(tree).
-compile(export_all).



tree() ->
    [
        {root,
            {redirect, <<"/hello">>}
        },

        {on, <<"hello">>,
            #{
                greeting => <<"Hello Jane Doe">>
            },
            [
                {exec, fun(Context) ->
                    io:format("Entered /hello~n"),
                    Context
                end},

                {get, [<<"world">>],
                    {response, greeting, <<" world!">>}
                },

                {is, [],
                    [
                        {exec, fun(Context) ->
                            io:format("Handling /hello~n"),
                            Context
                        end},

                        {get, [],
                            {response, greeting, <<"!">>}
                        },

                        {post, [],
                            {log, greeting,
                                {redirect, 302, <<"/hello">>}
                            }
                        }
                    ]
                }
            ]
        }
    ].



% {exec, fun(Context) ->
%     case maps:get(user, Context, undefined) of
%         undefined ->
%             {halt, {redirect, <<"/login">>}};

%         User ->
%             {continue, Context#{current_user => User}}
%     end
% end}

% {continue, NewContext}
% {halt, Response}
% {error, Reason}



% tree() ->
%     [
%         {root,
%             {redirect, <<"/hello">>}
%         },

%         {on, <<"hello">>,
%             #{
%                 greeting => <<"Hello Jane Doe">>
%             },
%             [
%                 {get, [<<"world">>],
%                     {response, greeting, <<" world!">>}
%                 },

%                 {is, [],
%                     [
%                         {get, [],
%                             {response, greeting, <<"!">>}
%                         },

%                         {post, [],
%                             {log, greeting,
%                                 {redirect, 302, <<"/hello">>}
%                             }
%                         }
%                     ]
%                 }
%             ]
%         }
%     ].













    % [
    %     {root,
    %         {redirect, <<"/hello">>}
    %     },

    %     {on, <<"hello">>,
    %         [
    %             {set, greeting, <<"Hello">>},

    %             {get, [<<"world">>],
    %                 {response, greeting, <<" world!">>}
    %             },

    %             {is, [],
    %                 [
    %                     {get, [],
    %                         {response, greeting, <<"!">>}
    %                     },

    %                     {post, [],
    %                         {log, greeting,
    %                             {redirect, 302, <<"/hello">>}
    %                         }
    %                     }
    %                 ]
    %             }
    %         ]
    %     }
    % ].