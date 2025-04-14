open Ast 




let adresse = ref 0

let increment () = 
  adresse := !adresse + 1 ; !adresse

type valeur = 
  InZ of int
  |InF of expr * arg list * (string*valeur) list
  |InFR of expr * string * arg list * (string*valeur) list
  |InA of int
  |InP of block * argp list * (string*valeur) list
  |InPR of block * string * argp list * (string*valeur) list
  |Any




let rec eval_expr expr env memoire= match expr with
  | ASTNum(e) -> InZ(e)

  | ASTId(e)-> 
      begin match e with
        |"true" -> InZ(1)
        |"false" -> InZ(0)
        |id -> 
          let rec match_environnement env =
            begin match env with 
              |[]->failwith "Environnement vide"
              |(a1,a2)::es-> 
                if (String.equal a1 id) then 
                  begin match a2 with
                    |InA(a)-> 
                      let rec match_memoire memoire = 
                        begin match memoire with 
                          |[]->failwith "Memoire vide"
                          |(a1,a2)::ms->  if a == a1 then a2 else match_memoire ms 
                        end
                      in match_memoire memoire 
                    |_->a2 
                  end
                else match_environnement es 
            end 
          in match_environnement env  
      end

  |ASTAnd(e1,e2) -> 
    begin match (eval_expr e1 env memoire) with
      |InZ(1)-> eval_expr e2 env memoire
      |InZ(0)-> InZ(0)
      | _ -> failwith "valeur incorrecte"
    end

  |ASTOr(e1,e2) -> 
    begin match (eval_expr e1 env memoire) with
      |InZ(1)->InZ(1)
      |InZ(0)-> eval_expr e2 env memoire
      | _ -> failwith "valeur incorrecte"
    end

  |ASTIf(cond,e1,e2)->
    begin match (eval_expr cond env memoire) with
      |InZ(1)->eval_expr e1 env memoire
      |InZ(0)->eval_expr e2 env memoire
      | _ -> failwith "valeur incorrecte"
    end

  |ASTFerm(args, expr) -> InF(expr, args, env)

  |ASTApp(id,list) -> 
    begin match id with
      |ASTId("not")-> 
        begin match (eval_expr (List.hd list) env memoire) with
          |(InZ(a))-> if a==0 then InZ(1) else InZ(0)
          | _ -> failwith "non défini"
        end

      |ASTId("eq")-> 
        begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
          |(InZ(a),InZ(b))-> if a==b then InZ(1) else InZ(0)
          | _ -> failwith "erreur lors de l'évaluation (eq)"
        end
                      
      |ASTId("lt")-> 
        begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
          |(InZ(a),InZ(b))-> if a<b then InZ(1) else InZ(0)
          | _ -> failwith "valeur incorrecte"
        end
      
      |ASTId("add")-> 
        begin match (eval_expr (List.hd list) env memoire, eval_expr (List.hd (List.tl list)) env memoire) with
          |(InZ(a),InZ(b))-> InZ(a+b)
          | _ -> failwith "valeur incorrecte"
        end
      
      |ASTId("sub")->
        begin match (eval_expr (List.hd list) env memoire,eval_expr (List.hd (List.tl list)) env memoire) with
          |(InZ(a),InZ(b))->InZ(a-b)
          | _ -> failwith "valeur incorrecte"
        end

      |ASTId("mul")->
        begin match (eval_expr (List.hd list) env memoire, eval_expr (List.hd (List.tl list)) env memoire) with
          |(InZ(a),InZ(b))->InZ(a*b)
          | _ -> failwith "erreur lors de l'évaluation  (mul)"
        end

      |ASTId("div")-> 
        begin match (eval_expr (List.hd list) env memoire, eval_expr (List.hd (List.tl list)) env memoire) with
          |(InZ(a),InZ(b))-> if b==0 then failwith "Division par 0" else InZ(a/b)
          | _ -> failwith "erreur lors de l'évaluation  (div)"
        end 

      |fonction -> 
        begin match (eval_expr fonction env memoire) with
          |InF(e',args',env')-> 
            let nouvelEnv = 
              let rec enrichirEnv envi liste args = 
                begin match (args,liste) with
                  |([],[]) -> envi
                  |((ASTArg(ASTId(nom),_))::as',e::es) -> 
                    enrichirEnv ((nom,eval_expr e env memoire)::envi) es as'
                  | _ -> failwith "non défini" 
                end 
              in enrichirEnv env' list args' 
            in (eval_expr e' nouvelEnv memoire) 

          |InFR(e', id, args', env') -> 
            let nouvelEnv = 
              let rec enrichirEnv envi liste args = 
                begin match (args,liste) with
                  |([],[]) -> envi
                  |((ASTArg(ASTId(nom),_))::as',e::es) -> 
                    enrichirEnv ((nom,eval_expr e env memoire)::envi) es as'
                  | _ -> failwith "non défini" 
                end
              in (id, InFR(e', id, args', env'))::(enrichirEnv env' list args') 
            in (eval_expr e' nouvelEnv memoire)

          | _ -> failwith "erreur lors de l'évaluation (fonctions)"
        end 
    end

let rec eval_expar expar env memoire = 
 begin match expar with
  | ASTExprp(e) -> eval_expr e env memoire
  | ASTExprpAdr(ASTId(id)) ->  
      let rec match_environnement env =
        begin match env with 
          |[]->failwith "Environnement vide"
          |(a1,a2)::es-> 
            if (String.equal a1 id) then 
              a2 
            else
              match_environnement es 
        end
      in match_environnement env
    | _ -> failwith "Valeur invalide"
  end


let rec eval_def def env memoire= 
  begin match def with
    |ASTConst(ident,_,e) -> 
      begin match ident with
        |ASTId(id) -> 
          let adresse = (eval_expr e env memoire) 
          in ((id,adresse)::env, memoire)
        | _ -> failwith "non défini"
      end

    |ASTFun(ident,_,args1,e) -> 
      begin match ident with
        |ASTId(id) -> 
          ((id,InF(e,args1,env))::env, memoire)
        | _ -> failwith "non défini"
      end

    |ASTFunRec(ident,_,args1,e) -> 
      begin match ident with
        |ASTId(id) -> 
          ((id,InFR(e,id,args1,env))::env, memoire)
        | _ -> failwith "non défini"
      end

    |ASTVar(ASTId(ident), _) -> 
      let adresse = increment() 
      in ((ident, InA(adresse))::env, (adresse,Any)::memoire)

    |ASTProc(id, args, block ) ->
      begin match id with
        | ASTId(id) -> ((id, InP(block, args, env))::env, memoire)
        | _ -> failwith "non défini"
      end
    |ASTProcRec(id, args, block) -> 
      begin match id with 
        | ASTId(id) -> ((id, InPR(block, id, args, env))::env, memoire)
        | _ -> failwith "non défini" 
      end 
    | _ -> failwith "non défini"
  end

let rec supp_elt_memoire memoire cle =
   match memoire with
    | [] -> []
    | (a, v)::ms -> if a == cle then supp_elt_memoire ms cle else (a, v)::supp_elt_memoire ms cle


let rec eval_stat stat env memoire flux =  match stat with 

  |ASTEcho(e) -> 
    begin match (eval_expr e env memoire) with
      |InZ(v)-> memoire, v::flux
      | _ -> failwith "Type invalide pour l'intruction ECHO int attendu"
    end     

  | ASTSet(ASTId(id), expr) ->
      let rec match_environnement env =
        match env with
          | [] -> failwith "Environnement vide"
          | (nom, valeur) :: rest ->
            if String.equal nom id then
              match valeur with
                | InA(addr) -> addr
                | _ -> failwith "La variable n'a pas d'emplacement en mémoire"
            else 
              match_environnement rest
      in let adresse = match_environnement env in

      let rec update_memory memoire =
        match memoire with
          | [] -> failwith "Memoire vide"
          | (a, v) :: ms ->
              if a = adresse then
                let new_memory = supp_elt_memoire memoire a in (a, eval_expr expr env memoire)::new_memory;
              else
                (a, v) :: update_memory ms
      in (update_memory memoire, flux)

  |ASTIF2( condition, block1, block2) ->
    begin match eval_expr condition env memoire  with
      | InZ(0) -> eval_block block2 env memoire flux
      | InZ(1) -> eval_block block1 env memoire flux
       | _ -> failwith "non défini" 
    end

  |ASTWhile( condition, block) -> 
    begin match eval_expr condition env memoire  with
      | InZ(0) -> (memoire, flux)
      | InZ(1) -> 
        let (memoire2, flux2) = eval_block block env memoire flux
        in eval_stat (ASTWhile( condition, block)) env memoire2 flux2
       | _ -> failwith "non défini" 
      end

  |ASTCall(expr, exprs) -> 
    begin match eval_expr expr env memoire  with

      | InP(block, args', env') -> 
          let nouvelEnv = 
            let rec enrichirEnv env liste args = 
              begin match (args,liste) with
                |([],[]) -> env
                |((ASTArgp(ASTId(nom),_))::as',e::es) -> 
                  enrichirEnv ((nom,eval_expar e env memoire )::env) es as'
                |((ASTArgpAdr(ASTId(nom),_))::as', e::es) -> enrichirEnv ((nom,eval_expar e env memoire )::env) es as'
                | _ -> failwith "non défini" 
              end 
            in enrichirEnv env' exprs args' 
          in (eval_block block nouvelEnv memoire flux)

      |InPR(block, ident, args', env') -> 
        let nouvelEnv = 
            let rec enrichirEnv env liste args = 
              begin match (args,liste) with
                |([],[]) -> env
                |((ASTArgp(ASTId(nom),_))::as',e::es) -> 
                  enrichirEnv ((nom,eval_expar e env memoire )::env) es as'
                |((ASTArgpAdr(ASTId(nom),_))::as', e::es) -> enrichirEnv ((nom,eval_expar e env memoire )::env) es as'
                | _ -> failwith "non défini" 
              end 
            in (ident,InPR(block, ident, args', env'))::enrichirEnv env' exprs args' 
          in (eval_block block nouvelEnv memoire flux)
       | _ -> failwith "non défini" 
    end
  | _ -> failwith "eval_stat: cas non géré"


and eval_cmd cmd env memoire flux = 
  begin match cmd with 
    | [] -> ([],[])
    | x::xs -> 
      begin match x with 
        | ASTStat(stat) -> 
          eval_stat stat env memoire flux

        | ASTdef(def, cmds) -> 
          let (env2, memoire2) = 
            eval_def def env memoire 
          in eval_cmd cmds env2 memoire2 flux

        | ASTcmd(stat, cmds) -> 
          let (memoire2, flux2) =
            eval_stat stat env memoire flux
          in eval_cmd cmds env memoire2 flux2
      end
  end

and eval_block cmds env memoire flux = 
  match cmds with 
    | ASTBlock(cmds) -> eval_cmd cmds env memoire flux

and eval_prog prog env memoire flux = eval_block prog env memoire flux

;;

let rec inverseTableau t = match t with
  |[]->[]
  |[a]->[a]
  |x::xs -> (inverseTableau xs)@[x];; 

let rec display_flux flux = 
  begin match flux with
    | [] -> Printf.printf ""
    | f::fs -> Printf.printf "%d\n" f; display_flux fs;  
  end
;;

let fname = Sys.argv.(1) in
  let ic = open_in fname in
    try
      let lexbuf = Lexing.from_channel ic in
        let p = Parser.prog Lexer.token lexbuf in 
          let env = [] in
            let memoire = [] in
              let flux  = [] in 
                let new_memory, new_flux = eval_prog p env memoire flux 
                  in  display_flux (inverseTableau new_flux);
    with Lexer.Eof ->
      exit 0
    ;;
