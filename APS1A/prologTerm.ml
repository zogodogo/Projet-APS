open Ast




let rec print_type_list ts= match ts with
  []->Printf.printf("")
  |t::ts-> (print_type t; if(List.length(ts) != 0) then Printf.printf(", ");print_type_list ts) 
  and print_type t = match t with 
  ASTBool -> Printf.printf("typebool")
  | ASTInt -> Printf.printf("typeint")
  | ASTVoid -> Printf.printf("typevoid")
  | _ -> failwith "Type invalide"
and print_types types = match types with
  ASTtypesFleche (ts, t) -> (Printf.printf("typesfleches("); 
    Printf.printf("["); 
    print_type_list ts; 
    Printf.printf("]"); 
    Printf.printf(", "); 
    print_type t;
    Printf.printf(")"))
  | _ -> failwith "Type invalide"



let rec print_expr e =
  match e with
      ASTNum n -> Printf.printf"num(%d)" n
    | ASTId x -> Printf.printf"id(\"%s\")" x
    | ASTApp(e, es) -> (
	Printf.printf"app(";
	print_expr e;
	Printf.printf",[";
	print_exprs es;
	Printf.printf"])"
      )
    | ASTIf (c, b, a) -> (Printf.printf("if( "); print_expr c; Printf.printf(", "); print_expr b; Printf.printf(", ");  print_expr a; Printf.printf(")") )
    | ASTAnd (c, b) -> (Printf.printf("and("); print_expr c; Printf.printf(", "); print_expr b; Printf.printf(")") )
    | ASTOr (c, b) -> (Printf.printf("or(");print_expr c; Printf.printf(", "); print_expr b; Printf.printf(")") )
    | ASTFerm (a, e) -> (Printf.printf("ferm([ "); print_args a; Printf.printf("] "); Printf.printf(", "); print_expr e; Printf.printf(")"))
and print_exprs es =
  match es with
      [] -> ()
    | [e] -> print_expr e
    | e::es -> (
	print_expr e;
	print_char ',';
	print_exprs es
      )

and print_exprp e = match e with
      |ASTExprp(e)-> Printf.printf("exprp(");print_expr e;Printf.printf(")")
      |ASTExprpAdr(e) -> (Printf.printf("exprpadr("); print_expr e;Printf.printf(")"))    
and print_exprsp es =
        match es with
            [] -> ()
          | [e] -> print_exprp e
          | e::es -> (
        print_exprp e;
        print_char ',';
        print_exprsp es)




and print_arg arg = match arg with
  ASTArg (e, t) -> (
    Printf.printf("arg(");
    print_expr e; 
    Printf.printf(", ");
    (match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (
    print_types l;
    )); Printf.printf(")"))
and print_args l = match l with
  []-> Printf.printf("")
  |l1::ls -> (
   
    print_arg l1;
    if (List.length(ls) != 0) then Printf.printf(" , ");
    print_args(ls)); 

and print_argp arg = match arg with
  ASTArgp (e, t) -> (
    Printf.printf("argp(");
    print_expr e; 
    Printf.printf(", ");
    ( match t with 
       ASTBool-> print_type t
       |ASTInt->print_type t|l-> ( print_types l; )); Printf.printf(")"
    )
  )
  | ASTArgpAdr (e, t) -> (
      Printf.printf("argpadr(");
      print_expr e; 
      Printf.printf(", ");
      ( match t with 
        ASTBool->  Printf.printf("ref(");print_type t;Printf.printf(")")
        |ASTInt-> Printf.printf("ref(");print_type t;Printf.printf(")")
        |l-> (
          Printf.printf("ref(");print_types l; Printf.printf(")")
        ); 
      );
      Printf.printf(")")
    )
    and print_argsp l = match l with
      []-> Printf.printf("")
      |l1::ls -> ( 
      print_argp l1;
      if (List.length(ls) != 0) then Printf.printf(" , ");
      print_argsp(ls)); 
    





and print_stat s =
  match s with
    ASTEcho e -> (
        Printf.printf("echo(");
        print_expr(e);
        Printf.printf(")")
      )
    | ASTSet (id, expr) -> (Printf.printf("set("); print_expr id; Printf.printf(", "); print_expr expr; Printf.printf(")"))
    | ASTWhile (id, block) -> (Printf.printf("while("); print_expr id; Printf.printf(", "); print_block block; Printf.printf(")"))
    | ASTIF2 (id, block, block2) -> (
        Printf.printf("if2("); 
        print_expr id; 
        Printf.printf(", "); 
        print_block block; 
        Printf.printf(", "); 
        print_block block2; 
        Printf.printf(")")
      )
    | ASTCall (id, exprs) -> (
      Printf.printf("call(");
      print_expr id;
      Printf.printf(", ["); 
      print_exprsp exprs;
      Printf.printf("])")
    )
    




and print_def d = match d with  
      ASTConst (i, t, e) -> (
    Printf.printf("const( "); 
    print_expr i;
    Printf.printf(", ");
    (match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (print_types l)); 
    Printf.printf(", ");
    print_expr e; 
    Printf.printf(")")
    )
    | ASTFun (i, t, args, e) -> (
    Printf.printf("fun( "); 
    print_expr i;
    Printf.printf(", ");
    (match t with ASTBool-> print_type t|ASTInt->print_type t|l-> (print_types l));
    Printf.printf(", ");
    Printf.printf(" [ "); 
    print_args args; 
    Printf.printf(" ] "); 
    Printf.printf(", ");
    print_expr e;
    Printf.printf(")")
    )
    | ASTFunRec (i, t, args, e) -> (
    Printf.printf("funrec( "); 
    print_expr i;
    Printf.printf(", ");
    (match t with ASTBool-> print_type t; |ASTInt->print_type t; |l-> (print_types l));
    Printf.printf(", ");
    Printf.printf(" [ "); 
    print_args args; 
    Printf.printf(" ] ");
    Printf.printf(", ");
    print_expr e;
    Printf.printf(" )")
    )
    | ASTVar(id, t) -> (
      Printf.printf("var("); 
      print_expr id;
      Printf.printf(", ");
      print_type t;
      Printf.printf(")"))
    | ASTProc(id, args, block) -> ( 
      Printf.printf("proc("); 
      print_expr id; 
      Printf.printf(", ");
      Printf.printf(" [ "); 
      print_argsp args; 
      Printf.printf(" ] "); 
      Printf.printf(", ");
      print_block block;
       Printf.printf(")") )
    | ASTProcRec(id, args, block) -> ( 
      Printf.printf("procrec("); 
      print_expr id; 
      Printf.printf(", ");
       Printf.printf(" [ "); 
    print_argsp args; 
    Printf.printf(" ] "); 
      Printf.printf(", ");
      print_block block ;
      Printf.printf(")") )
    

and print_cmd c =
  match c with
      ASTStat s -> print_stat s
      | ASTdef (d, cmds) -> (print_def d; Printf.printf(", ") ; print_cmds cmds)
      | ASTcmd (stat, cmds) -> (print_stat stat; Printf.printf(", "); print_cmds cmds)
	
and  print_cmds cs =
  match cs with
      c::[] -> print_cmd c
    | _ -> failwith "not yet implemented"
	and print_block block = match block with
     ASTBlock cmds -> (Printf.printf("block(["); print_cmds cmds; Printf.printf("])"))

and print_prog p =
  Printf.printf("prog(");
  print_block p;
  Printf.printf(")")
;;
	
let fname = Sys.argv.(1) in
let ic = open_in fname in
  try
    let lexbuf = Lexing.from_channel ic in
    let p = Parser.prog Lexer.token lexbuf in
      print_prog p;
      print_string ".\n"
  with Lexer.Eof ->
    exit 0
      
