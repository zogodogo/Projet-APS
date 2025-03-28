open Ast 


(* ASTdef(ASTConst(ASTId("x"),ASTInt,ASTNum(42)),[ASTStat(ASTEcho(ASTNum(42)))]) *)



type valeur = 
  InZ of int
  |InF of expr * arg list * (string*valeur) list
  |InFR of expr * string * arg list * (string*valeur) list
  (*|InP of valeur list -> valeur*)



let rec eval_expr expr env= match expr with
  | ASTNum(e) -> InZ(e)
  | ASTId(e)-> begin match e with
    |"true" -> InZ(1)
    |"false" -> InZ(0)
    |id -> let rec match_environnement e= match e with 
      |[]->failwith "Environnement vide"
      |(a1,a2)::es->if (String.equal a1 id) then a2 else match_environnement es in match_environnement env end
  |ASTAnd(e1,e2) -> begin match (eval_expr e1 env) with
    |InZ(1)-> eval_expr e2 env
    |InZ(0)-> InZ(0) end
  |ASTOr(e1,e2) -> begin match (eval_expr e1 env) with
    |InZ(1)->InZ(1)
    |InZ(0)-> eval_expr e2 env end
  |ASTIf(cond,e1,e2)->begin match (eval_expr cond env) with
    |InZ(1)->eval_expr e1 env
    |InZ(0)->eval_expr e2 env end
  |ASTFerm(args, expr) -> InF(expr, args, env)
  |ASTApp(id,list) -> begin match id with
                      |ASTId("not")->begin match (eval_expr (List.hd list) env) with
                                    |(InZ(a))->if a==0 then InZ(1) else InZ(0) end
                      |ASTId("eq")->begin match (eval_expr (List.hd list) env,eval_expr (List.hd (List.tl list)) env) with
                                    |(InZ(a),InZ(b))->if a==b then InZ(1) else InZ(0) end
                      |ASTId("lt")->begin match (eval_expr (List.hd list) env,eval_expr (List.hd (List.tl list)) env) with
                                    |(InZ(a),InZ(b))->if a<b then InZ(1) else InZ(0) end
                      |ASTId("add")->begin match (eval_expr (List.hd list) env,eval_expr (List.hd (List.tl list)) env) with
                                    |(InZ(a),InZ(b))->InZ(a+b) end
                      |ASTId("sub")->begin match (eval_expr (List.hd list) env,eval_expr (List.hd (List.tl list)) env) with
                                    |(InZ(a),InZ(b))->InZ(a-b) end
                      |ASTId("mul")->begin match (eval_expr (List.hd list) env,eval_expr (List.hd (List.tl list)) env) with
                                    |(InZ(a),InZ(b))->InZ(a*b) end
                      |ASTId("div")->begin match (eval_expr (List.hd list) env,eval_expr (List.hd (List.tl list)) env) with
                                    |(InZ(a),InZ(b))->if b==0 then failwith "Division par 0" else InZ(a/b) end 
                      |fonction -> begin match (eval_expr fonction env) with
                                      |InF(e',args',env')->let nouvelEnv = let rec enrichirEnv envi liste args= begin match (args,liste) with
                                                                                          |([],[]) -> envi
                                                                                          |((ASTArg(ASTId(nom),_))::as',e::es) -> enrichirEnv ((nom,eval_expr e env)::envi) es as' end in enrichirEnv env' list args' in (eval_expr e' nouvelEnv) 
                                      | InFR(e', id, args', env') -> let nouvelEnv = let rec enrichirEnv envi liste args= begin match (args,liste) with
                                                                                          |([],[]) -> envi
                                                                                          |((ASTArg(ASTId(nom),_))::as',e::es) -> enrichirEnv ((nom,eval_expr e env)::envi) es as' end in (id, InFR(e', id, args', env'))::(enrichirEnv env' list args') in (eval_expr e' nouvelEnv) end end
                      




                      


let rec eval_def def env=match def with
|ASTConst(ident,_,e) -> begin match ident with
                        |ASTId(id) -> let valeur = (eval_expr e env) in (id,valeur)::env end
|ASTFun(ident,_,args1,e) -> begin match ident with
                            |ASTId(id)->(id,InF(e,args1,env))::env end
|ASTFunRec(ident,_,args1,e) -> begin match ident with
                              |ASTId(id)->(id,InFR(e,id,args1,env))::env end



let rec eval_stat stat env= 
match stat with 
  |ASTEcho(e) -> begin match (eval_expr e env) with
                |InZ(v)-> v end                                     


 (* let rec eval_cmd cmd env = begin match cmd with
                          |ASTStat(stat)->eval_stat stat env
                          |ASTdef(def,cmds1)-> eval_cmds cmds1 (eval_def def env) end
and eval_cmds cmds env = begin match cmds with
                        |x::xs-> begin match x with
                                |ASTStat(x)-> eval_stat x env
                                |autre -> eval_cmds xs (eval_cmd autre env) end end  *)

let rec eval_cmd cmd env = match cmd with 
                            | x::xs -> match x with 
                              | ASTStat(stat) -> eval_stat stat env 
                              | ASTdef(def, cmds) -> let env2 = eval_def def env in eval_cmd cmds env2
let eval_prog prog env = eval_cmd prog env                     
        







;;
let fname = Sys.argv.(1) in
let ic = open_in fname in
  try
    let lexbuf = Lexing.from_channel ic in
    let p = Parser.prog Lexer.token lexbuf in 
    let env = [] in
       let flux = eval_prog p env in Printf.printf "%d\n" flux;
    
  with Lexer.Eof ->
    exit 0
  
