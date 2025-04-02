open Ast 


(* ASTdef(ASTConst(ASTId("x"),ASTInt,ASTNum(42)),[ASTStat(ASTEcho(ASTNum(42)))]) *)

let adresse = ref 0

let increment () = 
  x := !x + 1  

type valeur = 
  InZ of int
  |InF of expr * arg list * (string*valeur) list
  |InFR of expr * string * arg list * (string*valeur) list
  |InA of int
  |InP of block * arg list * (string*valeur) list
  |InPR of block * string * arg list * (string*valeur) list
  |Any




let rec eval_expr expr env memoire= match expr with
  | ASTNum(e) -> InZ(e)
  | ASTId(e)-> begin match e with
    |"true" -> InZ(1)
    |"false" -> InZ(0)
    |id -> let rec match_environnement e=begin match e with 
      |[]->failwith "Environnement vide"
      |(a1,a2)::es->if (String.equal a1 id) then begin match a2 with
                                                  |InA(a)->let rec match_memoire m= begin match m with 
                                                                                    |[]->failwith "Memoire vide"
                                                                                    |(a1,a2)::es->if a == a1 then a2 else match_memoire es in match_memoire memoire end
                                                  |_->a2
                    else match_environnement es in match_environnement env end end

  |ASTAnd(e1,e2) -> begin match (eval_expr e1 env) with
    |InZ(1)-> eval_expr e2 env memoire
    |InZ(0)-> InZ(0) end
  |ASTOr(e1,e2) -> begin match (eval_expr e1 env) with
    |InZ(1)->InZ(1)
    |InZ(0)-> eval_expr e2 env memoire end
  |ASTIf(cond,e1,e2)->begin match (eval_expr cond env) with
    |InZ(1)->eval_expr e1 env memoire
    |InZ(0)->eval_expr e2 env memoire end
  |ASTFerm(args, expr) -> InF(expr, args, env)
  |ASTApp(id,list) -> begin match id with
                      |ASTId("not")->begin match (eval_expr (List.hd list) env memoire) with
                                    |(InZ(a))->if a==0 then InZ(1) else InZ(0) end
                      |ASTId("eq")->begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
                                    |(InZ(a),InZ(b))->if a==b then InZ(1) else InZ(0) end
                      |ASTId("lt")->begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
                                    |(InZ(a),InZ(b))->if a<b then InZ(1) else InZ(0) end
                      |ASTId("add")->begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
                                    |(InZ(a),InZ(b))->InZ(a+b) end
                      |ASTId("sub")->begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
                                    |(InZ(a),InZ(b))->InZ(a-b) end
                      |ASTId("mul")->begin match (eval_expr (List.hd list) env memoire, eval_expr (List.hd (List.tl list)) env memoire) with
                                    |(InZ(a),InZ(b))->InZ(a*b) end
                      |ASTId("div")->begin match (eval_expr (List.hd list) env memoire, eval_expr (List.hd (List.tl list)) env memoire) with
                                    |(InZ(a),InZ(b))->if b==0 then failwith "Division par 0" else InZ(a/b) end 
                      |fonction -> begin match (eval_expr fonction env memoire) with
                                      |InF(e',args',env', memoire)->let nouvelEnv = let rec enrichirEnv envi liste args= begin match (args,liste) with
                                                                                          |([],[]) -> envi
                                                                                          |((ASTArg(ASTId(nom),_))::as',e::es) -> enrichirEnv ((nom,eval_expr e env memoire)::envi) es as' end in enrichirEnv env' list args' in (eval_expr e' nouvelEnv memoire) 
                                      | InFR(e', id, args', env') -> let nouvelEnv = let rec enrichirEnv envi liste args= begin match (args,liste) with
                                                                                          |([],[]) -> envi
                                                                                          |((ASTArg(ASTId(nom),_))::as',e::es) -> enrichirEnv ((nom,eval_expr e env memoire)::envi) es as' end in (id, InFR(e', id, args', env'))::(enrichirEnv env' list args') in (eval_expr e' nouvelEnv memoire) end end
                      



let rec eval_def def env memoire=match def with
|ASTConst(ident,_,e) -> begin match ident with
                        |ASTId(id) -> let adresse = (eval_expr e env memoire) in (id,adresse)::env end
|ASTFun(ident,_,args1,e) -> begin match ident with
                            |ASTId(id)->(id,InF(e,args1,env))::env end
|ASTFunRec(ident,_,args1,e) -> begin match ident with
                              |ASTId(id)->(id,InFR(e,id,args1,env))::env end
|ASTVar(ident, _) -> let adresse = increment() in (ident, inA(adresse))::env; (inA(adresse),Any)::memoire 



let rec eval_stat stat env memoire = 
match stat with 
  |ASTEcho(e) -> begin match (eval_expr e env memoire) with
                |InZ(v)-> v end     
  | ASTSet(id, e) -> begin match id with
                      | AstId(id) -> let rec match_environnement e=begin match e with 
                      |[]->failwith "Environnement vide"
                      |(a1,a2)::es-> begin  if (String.equal a1 id) then begin match m with 
                        |[]->failwith "Memoire vide"
                        |(a1,a2)::es->if a == a1 then a2 else match_memoire es in match_memoire memoire end
            |_->a2


let rec eval_cmd cmd env memoire = match cmd with 
                            | x::xs -> match x with 
                              | ASTStat(stat) -> eval_stat stat env 
                              | ASTdef(def, cmds) -> let env2 = eval_def def env in eval_cmd cmds env2
and eval_block cmds env memoire = eval_cmd cmds env memoire
and eval_prog prog env memoire = eval_block prog env memoire                     
        







;;
let fname = Sys.argv.(1) in
let ic = open_in fname in
  try
    let lexbuf = Lexing.from_channel ic in
    let p = Parser.prog Lexer.token lexbuf in 
    let env = [] in
    let memoire = [] in
       let flux = eval_prog p env memoire in Printf.printf "%d\n" flux;
    
  with Lexer.Eof ->
    exit 0
  
