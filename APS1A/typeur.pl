
bt_prog(prog(Cs)) :-   
    is_init_env(G),
    bt_block(G, Cs, typevoid).

bt_block(G, block(Cs), typevoid) :- 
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
        ("mul", typesfleches([typeint, typeint], typeint)),
        ("div", typesfleches([typeint, typeint], typeint))
    ].


bt_cmds(_,[]).

bt_cmds(G,[echo(S)]):- bt_stat(G,echo(S),typevoid). 

bt_cmds(G,[D|Cs]):-                
    bt_def(G, D, G2),
    bt_cmds(G2,Cs).

bt_cmds(G, [S|Cs]) :- 
    bt_stat(G, S, typevoid),
    bt_cmds(G, Cs).



extract_types([],[]).
extract_types([arg(_,T)|R], [T|RES] ) :-
extract_types(R,RES).


extract_types_2([],[]).
extract_types_2([argp(_,T)|R], [T|RES] ) :-
extract_types_2(R,RES).
extract_types_2([argpadr(_,T)|R], [T|RES] ) :-
extract_types_2(R,RES).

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
    bt_arg(G, Args, G3),
    bt_expr(G3,E,T).

bt_def(G, var(id(X), typeint), G2) :-
    G2=[(X,ref(typeint))|G].

bt_def(G, var(id(X), typebool), G2) :-
    G2=[(X,ref(typebool))|G].


bt_def(G, proc(id(X), Args, B), G2) :-
    extract_types_2(Args,Ts),
    G2=[(X, typesfleches(Ts, typevoid))|G],
    bt_argp(G2, Args, G3),
    bt_block(G3, B, typevoid).

bt_def(G, procrec(id(X), Args, B), G2) :-
    extract_types_2(Args, Ts),
    G2=[(X, typesfleches(Ts, typevoid))|G],
    bt_argp(G2, Args, G3),
    bt_block(G3, B, typevoid).


bt_stat(G,echo(E), typevoid):-
    bt_expr(G,E,typeint).


bt_stat(G, set(id(X), E), typevoid) :-
    bt_expr(G, E, T),
    bt_expr(G, id(X), ref(T)).

bt_stat(G, if2(E, B1, B2), typevoid) :-
    bt_expr(G, E, typebool),
    bt_block(G, B1, typevoid),
    bt_block(G, B2, typevoid).

bt_stat(G, while(E, B), typevoid) :- 
    bt_expr(G, E, typebool),
    bt_block(G, B, typevoid).

bt_stat(G,call(ID,ES),typevoid):-
    bt_expars(G,ES,TS),
    bt_expr(G,ID,typesfleches(TS, typevoid)).


bt_expr(_,num(_),typeint).
bt_expr(G, id(X), ref(T)) :-member((X, ref(T)), G). 
bt_expr(G, id(X), T) :- member((X,T), G), T \= ref(_).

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

bt_exprs(G,[E|Es],[T|TS]):-
    bt_expr(G,E,T),
    bt_exprs(G,Es,TS).

bt_expar(G, exprpadr(E), ref(T)) :- 
    bt_expr(G, E, ref(T)).

bt_expar(G, exprp(E), T) :-
    bt_expr(G,E,T),  T \= ref(_).

bt_expars(_,[],[]).
bt_expars(G,[E|Es],[T|TS]):-
    bt_expar(G,E,T),
    bt_expars(G,Es,TS).


bt_arg(G, [], G).
bt_arg(G,[arg(id(X),T)|As], G2) :-
    G1=[(X,T)|G],
    bt_arg(G1, As, G2).

bt_argp(G, [], G).
bt_argp(G,[argpadr(id(X),ref(T))|As], G2) :-
    G1=[(X,ref(T))|G],
    bt_argp(G1, As, G2).

bt_argp(G,[argp(id(X),T)|As], G2) :-
    G1=[(X,T)|G],
    bt_argp(G1, As, G2).

:-
    read(The_program),
    bt_prog(The_program),
    writeln("Typage réussi").
