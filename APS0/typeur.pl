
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


bt_def(G,const(id(X),T,E),G2):- 
    bt_expr(G,E,T),
    G2=[(X,T)|G].                                     

bt_def(G,fun(id(X),T,Args,E),G2):-
    bt_expr([G|Args],E,T).                         
    
    

bt_stat(G,E):-
    bt_expr(G,E,typeint).


bt_expr(G,num(X),typeint).
bt_expr(G, id(X), T) :- member( (X,T), G).
bt_expr(G,if(E1,E2,E3),T):- bt_expr(G,E1,typebool),bt_expr(G,E2,T),bt_expr(G,E3,T). 
bt_expr(G,or(E1,E2),typebool):-bt_expr(G,E1,typebool),bt_expr(G,E2,typebool). 
bt_expr(G,and(E1,E2),typebool):-bt_expr(G,E1,typebool),bt_expr(G,E2,typebool). 

bt_expr(G,A,E,T):- bt_expr(G|A,E,T).




:- 
    read(The_program),
    bt_prog(The_program).
