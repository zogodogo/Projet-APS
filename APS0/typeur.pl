
bt_prog(prog(Cs)) :-   
    is_init_env(G),
    bt_cmds(G, Cs).
    

is_init_env(G) :-
    G = [
        ("true",typebool),
        ("false",typebool),
        ("not",typesfleches([typebool],typebool)),
        ("eq",typesfleches([typeint, typeint], typebool)),
        ("lt",typesfleches([typeint, typeint], typebool)),
        ("add", typesfleches([typeint, typeint], typeint)),
        ("sub", typesfleches([typeint, typeint], typeint)),
        ("mult", typesfleches([typeint, typeint], typeint)),
        ("div", typesfleches([typeint, typeint], typeint))
    ].

bt_cmds(G,[echo(S)]):- bt_stat(G,S). 

bt_cmds(G,[D|Cs]):-                
    bt_def(G, D, G2),
    bt_cmds(G2,Cs).




extract_types([],[]).

extract_types([arg(_,T)|R], [T|RES] ) :-
extract_types(R,RES).


bt_def(G,const(id(X),T,E),G2):- 
    bt_expr(G,E,T),
    G2=[(X,T)|G].

bt_def(G,fun(id(X),T,Args,E),G2):-

    extract_types(Args,Ts), 
    G2=[(X,typesfleches(Ts,T))|G],
    bt_arg(G, Args, G3),
    bt_expr(G3,E,T).

bt_def(G,funrec(id(X),T,Args,E),G2) :-
    extract_types(Args,Ts), 
    G2=[(X,typesfleches(Ts,T))|G],

    bt_arg(G2, Args, G3),
    bt_expr(G3,E,T).






bt_stat(G,E):-
    bt_expr(G,E,typeint).


bt_expr(_,num(_),typeint).
bt_expr(G, id(X), T) :- member( (X,T), G).
bt_expr(G,if(E1,E2,E3),T):- bt_expr(G,E1,typebool),bt_expr(G,E2,T),bt_expr(G,E3,T). 
bt_expr(G,or(E1,E2),typebool):-bt_expr(G,E1,typebool),bt_expr(G,E2,typebool). 
bt_expr(G,and(E1,E2),typebool):-bt_expr(G,E1,typebool),bt_expr(G,E2,typebool). 
bt_expr(G,app(E,Es),T):- 
    bt_exprs(G,Es,Ts),
    bt_expr(G,E,typesfleches(Ts,T)).

bt_expr(G, ferm(A, E), typesfleches(TS, T)) :- 
    extract_types(A, TS),
    bt_arg(G, A, G2),
    bt_expr(G2, E, T).


bt_exprs(_, [], []).

bt_exprs(G,[E|Es],[T|Ts]):-
    bt_expr(G,E,T),
    bt_exprs(G,Es,Ts).

bt_arg(G, [], G).
bt_arg(G,[arg(id(X),T)|As], G2) :-
    G1=[(X,T)|G],
    bt_arg(G1, As, G2).





:-
    read(The_program),
    bt_prog(The_program),
    writeln("Typage réussi").
    

