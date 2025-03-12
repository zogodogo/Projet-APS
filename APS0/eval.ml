open Ast 


(* ASTdef(ASTConst(ASTId("x"),ASTInt,ASTNum(42)),[ASTStat(ASTEcho(ASTNum(42)))]) *)


type valeur = 
  InZ of int
  |InF of expr * arg list * (string*valeur) list
  |InFR of expr * string * arg list * (string*valeur) list
  |InP of valeur list * valeur

(*type environnement = E of (string*valeur) list*)



(*let rec eval_prog prog =
let rec eval_cmds cmds = match cmds with*)

let rec eval_def def env=match def with
  |ASTConst(ident,_,e) -> let valeur = (eval_expr e env) in (ident,valeur)::env
  |ASTFun(ident,_,args1,e) -> (ident,InF(e,args1,env))::env
  |ASTFunRec(ident,_,args1,e) ->(ident,InFr(e,ident,args1,env))::env


let rec eval_stat stat= 
  match stat with 
    |ASTEcho(e) -> match (eval_expr e) with
    |InZ(e)-> e 


let rec eval_expr expr env= 
  | ASTNum(e) -> InZ(e)
  | ASTId(e)-> match e with
    |"true" -> InZ(1)
    |"false" -> InZ(0)
    |id -> let rec match_environnement e= match e with 
      |[]->failwith "Environnement vide"
      |(a1,a2)::es->if a1==id then a2 else match_environnement es in match_environnement env
  |ASTAnd(e1,e2) -> match (eval_expr e1) with
    |InZ(1)-> eval_expr e2
    |InZ(0)-> inZ(0)
  |ASTOr(e1,e2) -> match (eval_expr e1) with
    |InZ(1)->inZ(1)
    |InZ(0)-> eval_expr e2
  |ASTIf(cond,e1,e2)->match (eval_expr cond) with
    |InZ(1)->eval_expr e1
    |InZ(0)->eval_expr e2
  





let rec eval_def def=match def with
  |ASTConst(ident,t,expr)-> 


(*Gérer PRIM1 et PRIM2 dans expr plus tard
-Faire une variable globale pour les prim potentiellement
-Faire pour expr => ABS APP APPR
*)
