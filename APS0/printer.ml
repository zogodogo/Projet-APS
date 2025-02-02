open Ast

let print_stat s =
  match s with
      ASTEcho e -> (
	Printf.printf("ECHO");
	(*print_expr(e);*)
  )
;;

let print_cmd c = match c with
  ASTStat s -> print_stat s
  (*|ASTdef d commandes -> (print_def d ";";print_cmds commandes);;*)


let rec print_cmds cs =
  match cs with
      c::[] -> print_cmd c
    | _ -> failwith "not yet implemented";;


let print_prog p =
  Printf.printf("[");
  print_cmds p;
  Printf.printf("]")
;;




let print_def d=match d with
  ASTConst(i,t,e) -> (Printf.printf("CONST ");print_ident i; 
  print_type t;print_expr e)
  |ASTFun(i,t,a,e) -> (Printf.printf("FUN");print_ident i;
  print_type t;print_args a;print_expr e)
  |ASTFun(i,t,a,e) -> (Printf.printf("FUN REC");print_ident i;
  print_type t;print_args a;print_expr e)
;;

let print_type t= match t with
ASTBool -> Printf.printf("Bool")
|ASTInt  -> Printf.printf("Int")
|ASTtypes(entrees,retour) -> Printf.printf("("^print_type_entrees entrees 
^"->"^ print_type retour ^")")

and print_type_entrees liste= match liste with
|[]-> Printf.printf("")
|[e]-> print_type e
|e::list->(
	print_type e;
	print_char '*';
	print_type_entrees list
      )


