open Ast

let rec print_type_list ts= match ts with
  []->Printf.printf("")
  |t::ts-> (print_type t; if(List.length(ts) != 0) then Printf.printf(" * ");print_type_list ts) 
  and print_type t = match t with 
  ASTBool -> Printf.printf("bool ")
  | ASTInt -> Printf.printf("int ")
and print_types types = match types with
 ASTtypesFleche (ts, t) -> (print_type_list ts; Printf.printf(" -> ");print_type t)




let rec print_expr e = match e with
  ASTNum e -> Printf.printf(" "); print_int(e); Printf.printf(" ")
  | ASTId e -> Printf.printf(" "); print_string(e); Printf.printf(" ")
  | ASTIf (c, b, a) -> (Printf.printf("(");Printf.printf("if "); print_expr c; print_expr b; print_expr a; Printf.printf(")") )
  | ASTAnd (c, b) -> (Printf.printf("(");Printf.printf("and "); print_expr c; print_expr b; Printf.printf(")") )
  | ASTOr (c, b) -> (Printf.printf("(");Printf.printf("or "); print_expr c; print_expr b; Printf.printf(")") )
  | ASTFerm (a, e) -> (Printf.printf("[ "); print_args a; Printf.printf("] "); print_expr e;)
  | ASTApp (c, l) -> (Printf.printf("("); print_expr c; Printf.printf(" "); print_exprs l; Printf.printf(")") )
 
and print_exprs l = match l with
        [] -> ()
        | [e] -> print_expr e
        | e::es -> (
        print_expr e;
        if (List.length(es) != 0) then 
        print_char ' ';

        print_exprs es)
and print_arg arg = match arg with
  ASTArg (e, t) -> (print_expr e; Printf.printf(" : ");(match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (Printf.printf(" ( ");print_types l;Printf.printf(")"))))
and print_args l = match l with
  []-> Printf.printf("")
  |l1::ls -> print_arg l1;if (List.length(ls) != 0) then Printf.printf(" , ");print_args(ls);;



let print_stat s =
  match s with
      ASTEcho e -> (Printf.printf("ECHO ");
	    print_expr(e);
    )
;;




let print_def d = match d with  
  ASTConst (i, t, e) -> (Printf.printf("CONST "); print_expr i; (match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (Printf.printf(" ( ");print_types l; Printf.printf(") "))); print_expr e;)
  |ASTFun (i, t, args, e) -> (Printf.printf("FUN "); print_expr i;(match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (Printf.printf(" ( ");print_types l; Printf.printf(") ")));Printf.printf(" [ "); print_args args; Printf.printf(" ] "); print_expr e;)
  |ASTFunRec (i, t, args, e) -> (Printf.printf("FUN REC"); print_expr i;(match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (Printf.printf(" ( ");print_types l; Printf.printf(") ")));Printf.printf(" [ "); print_args args; Printf.printf(" ] "); print_expr e;)

let rec print_cmd c =
  match c with
      ASTStat s -> print_stat s
    |  ASTdef (d, cmds) -> (
      print_def d; 
      Printf.printf(", ") ; 
      Printf.printf("[");
      print_cmds cmds;
      Printf.printf("]");
      )
  and print_cmds cs =
  match cs with
    c::[] -> print_cmd c
      | _ -> failwith "not yet implemented";;
    

let print_prog p =
  Printf.printf("[ ");
  print_cmds p;
  Printf.printf(" ]")
;;


let fname = Sys.argv.(1) in
let ic = open_in fname in
  try
    let lexbuf = Lexing.from_channel ic in
    let p = Parser.prog Lexer.token lexbuf in
      print_prog p;
      print_string "\n"
  with Lexer.Eof ->
    exit 0

