open Ast 


(* ASTdef(ASTConst(ASTId("x"),ASTInt,ASTNum(42)),[ASTStat(ASTEcho(ASTNum(42)))]) *)

(*inP pour les primitives*)

let environnement 

let rec eval_prog prog =


let rec eval_cmds cmds = match cmds with

let rec eval_defs defs=match defs with





let rec eval_def def=match def with
  |ASTConst(ident,t,expr)-> 


