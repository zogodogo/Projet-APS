type token =
  | NUM of (int)
  | IDENT of (string)
  | LPAR
  | RPAR
  | LBRA
  | RBRA
  | PV
  | DP
  | VIR
  | ETOI
  | FLEC
  | CONST
  | FUN
  | REC
  | ECHO
  | IF
  | AND
  | OR
  | BOOL
  | INT

open Parsing;;
let _ = parse_error;;
# 2 "parser.mly"

open Ast

# 30 "parser.ml"
let yytransl_const = [|
  259 (* LPAR *);
  260 (* RPAR *);
  261 (* LBRA *);
  262 (* RBRA *);
  263 (* PV *);
  264 (* DP *);
  265 (* VIR *);
  266 (* ETOI *);
  267 (* FLEC *);
  268 (* CONST *);
  269 (* FUN *);
  270 (* REC *);
  271 (* ECHO *);
  272 (* IF *);
  273 (* AND *);
  274 (* OR *);
  275 (* BOOL *);
  276 (* INT *);
    0|]

let yytransl_block = [|
  257 (* NUM *);
  258 (* IDENT *);
    0|]

let yylhs = "\255\255\
\004\000\003\000\003\000\001\000\001\000\001\000\001\000\001\000\
\001\000\001\000\005\000\005\000\005\000\006\000\006\000\006\000\
\007\000\008\000\009\000\010\000\002\000\002\000\000\000"

let yylen = "\002\000\
\003\000\001\000\003\000\001\000\001\000\004\000\003\000\003\000\
\004\000\004\000\004\000\005\000\006\000\001\000\001\000\003\000\
\003\000\003\000\003\000\002\000\001\000\002\000\002\000"

let yydefred = "\000\000\
\000\000\000\000\000\000\023\000\000\000\000\000\000\000\000\000\
\000\000\002\000\000\000\000\000\000\000\004\000\005\000\000\000\
\000\000\000\000\000\000\000\000\020\000\001\000\000\000\014\000\
\015\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\003\000\000\000\011\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\007\000\008\000\
\000\000\000\000\000\000\012\000\000\000\022\000\010\000\000\000\
\009\000\006\000\013\000"

let yydgoto = "\002\000\
\042\000\043\000\008\000\004\000\009\000\026\000\027\000\032\000\
\000\000\010\000"

let yysindex = "\007\000\
\010\255\000\000\058\255\000\000\021\255\020\255\064\255\024\255\
\025\255\000\000\005\255\005\255\033\255\000\000\000\000\064\255\
\035\255\064\255\064\255\064\255\000\000\000\000\058\255\000\000\
\000\000\000\255\032\255\004\255\005\255\064\255\042\255\047\255\
\064\255\064\255\064\255\000\000\005\255\000\000\005\255\064\255\
\004\255\064\255\050\255\005\255\064\255\064\255\000\000\000\000\
\048\255\032\255\048\255\000\000\064\255\000\000\000\000\048\255\
\000\000\000\000\000\000"

let yyrindex = "\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\055\255\000\000\000\000\000\000\000\000\000\000\000\000\
\000\000\000\000\039\255\000\000\000\000\000\000\000\000\046\255\
\000\000\000\000\000\000"

let yygindex = "\000\000\
\249\255\018\000\038\000\000\000\000\000\248\255\031\000\235\255\
\000\000\000\000"

let yytablesize = 82
let yytable = "\021\000\
\014\000\015\000\016\000\028\000\017\000\031\000\040\000\001\000\
\030\000\037\000\033\000\034\000\035\000\037\000\003\000\018\000\
\019\000\020\000\038\000\053\000\041\000\012\000\011\000\024\000\
\025\000\046\000\047\000\048\000\049\000\022\000\051\000\023\000\
\052\000\013\000\029\000\056\000\031\000\057\000\058\000\016\000\
\016\000\016\000\039\000\016\000\016\000\059\000\018\000\018\000\
\018\000\044\000\018\000\018\000\045\000\055\000\016\000\016\000\
\016\000\037\000\021\000\054\000\036\000\018\000\018\000\018\000\
\014\000\015\000\016\000\050\000\017\000\005\000\006\000\000\000\
\007\000\000\000\000\000\000\000\000\000\000\000\000\000\018\000\
\019\000\020\000"

let yycheck = "\007\000\
\001\001\002\001\003\001\012\000\005\001\002\001\028\000\001\000\
\016\000\010\001\018\000\019\000\020\000\010\001\005\001\016\001\
\017\001\018\001\026\000\041\000\029\000\002\001\002\001\019\001\
\020\001\033\000\034\000\035\000\037\000\006\001\039\000\007\001\
\040\000\014\001\002\001\044\000\002\001\045\000\046\000\001\001\
\002\001\003\001\011\001\005\001\006\001\053\000\001\001\002\001\
\003\001\008\001\005\001\006\001\006\001\004\001\016\001\017\001\
\018\001\010\001\004\001\042\000\023\000\016\001\017\001\018\001\
\001\001\002\001\003\001\037\000\005\001\012\001\013\001\255\255\
\015\001\255\255\255\255\255\255\255\255\255\255\255\255\016\001\
\017\001\018\001"

let yynames_const = "\
  LPAR\000\
  RPAR\000\
  LBRA\000\
  RBRA\000\
  PV\000\
  DP\000\
  VIR\000\
  ETOI\000\
  FLEC\000\
  CONST\000\
  FUN\000\
  REC\000\
  ECHO\000\
  IF\000\
  AND\000\
  OR\000\
  BOOL\000\
  INT\000\
  "

let yynames_block = "\
  NUM\000\
  IDENT\000\
  "

let yyact = [|
  (fun _ -> failwith "parser")
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Ast.cmd list) in
    Obj.repr(
# 40 "parser.mly"
                        ( _2 )
# 165 "parser.ml"
               : Ast.cmd list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : 'stat) in
    Obj.repr(
# 44 "parser.mly"
                        ( [ASTStat(_1)] )
# 172 "parser.ml"
               : Ast.cmd list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Ast.def) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.cmd list) in
    Obj.repr(
# 45 "parser.mly"
                        (  [ASTdef(_1,_3)] )
# 180 "parser.ml"
               : Ast.cmd list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : int) in
    Obj.repr(
# 49 "parser.mly"
                        ( ASTNum(_1) )
# 187 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : string) in
    Obj.repr(
# 50 "parser.mly"
                        ( ASTId(_1) )
# 194 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 2 : Ast.expr) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : Ast.expr) in
    let _4 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 51 "parser.mly"
                        (ASTIf(_2,_3,_4))
# 203 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Ast.expr) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 52 "parser.mly"
                        (ASTAnd(_2,_3))
# 211 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 1 : Ast.expr) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 53 "parser.mly"
                        (ASTOr(_2,_3))
# 219 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 2 : Ast.arg) in
    let _4 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 54 "parser.mly"
                       (ASTFerm(_2,_4))
# 227 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 2 : Ast.expr) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : Ast.expr list) in
    Obj.repr(
# 55 "parser.mly"
                        ( ASTApp(_2, _3) )
# 235 "parser.ml"
               : Ast.expr))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 2 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 1 : Ast.t) in
    let _4 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 59 "parser.mly"
                     (ASTConst (ASTId(_2), _3, _4))
# 244 "parser.ml"
               : Ast.def))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 2 : Ast.t) in
    let _4 = (Parsing.peek_val __caml_parser_env 1 : Ast.arg) in
    let _5 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 60 "parser.mly"
                        (ASTFun(ASTId(_2),_3,_4,_5))
# 254 "parser.ml"
               : Ast.def))
; (fun __caml_parser_env ->
    let _3 = (Parsing.peek_val __caml_parser_env 3 : string) in
    let _4 = (Parsing.peek_val __caml_parser_env 2 : Ast.t) in
    let _5 = (Parsing.peek_val __caml_parser_env 1 : Ast.arg) in
    let _6 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 61 "parser.mly"
                            (ASTFun(ASTId(_3),_4,_5,_6))
# 264 "parser.ml"
               : Ast.def))
; (fun __caml_parser_env ->
    Obj.repr(
# 65 "parser.mly"
       (ASTBool)
# 270 "parser.ml"
               : Ast.t))
; (fun __caml_parser_env ->
    Obj.repr(
# 66 "parser.mly"
       (ASTInt)
# 276 "parser.ml"
               : Ast.t))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Ast.t list) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.t) in
    Obj.repr(
# 67 "parser.mly"
              (ASTtypesFleche(_1,_3))
# 284 "parser.ml"
               : Ast.t))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Ast.t) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.t list) in
    Obj.repr(
# 71 "parser.mly"
             ([ASTTypesEtoile(_1,_3)])
# 292 "parser.ml"
               : Ast.t list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : string) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.t) in
    Obj.repr(
# 75 "parser.mly"
             (ASTArg(ASTId(_1),_3))
# 300 "parser.ml"
               : Ast.arg))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 2 : Ast.arg) in
    let _3 = (Parsing.peek_val __caml_parser_env 0 : Ast.arg list) in
    Obj.repr(
# 79 "parser.mly"
                ([ASTArgs(_1,_3)])
# 308 "parser.ml"
               : Ast.arg list))
; (fun __caml_parser_env ->
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 83 "parser.mly"
                        ( ASTEcho(_2) )
# 315 "parser.ml"
               : 'stat))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr) in
    Obj.repr(
# 89 "parser.mly"
             ( [_1] )
# 322 "parser.ml"
               : Ast.expr list))
; (fun __caml_parser_env ->
    let _1 = (Parsing.peek_val __caml_parser_env 1 : Ast.expr) in
    let _2 = (Parsing.peek_val __caml_parser_env 0 : Ast.expr list) in
    Obj.repr(
# 90 "parser.mly"
             ( _1::_2 )
# 330 "parser.ml"
               : Ast.expr list))
(* Entry prog *)
; (fun __caml_parser_env -> raise (Parsing.YYexit (Parsing.peek_val __caml_parser_env 0)))
|]
let yytables =
  { Parsing.actions=yyact;
    Parsing.transl_const=yytransl_const;
    Parsing.transl_block=yytransl_block;
    Parsing.lhs=yylhs;
    Parsing.len=yylen;
    Parsing.defred=yydefred;
    Parsing.dgoto=yydgoto;
    Parsing.sindex=yysindex;
    Parsing.rindex=yyrindex;
    Parsing.gindex=yygindex;
    Parsing.tablesize=yytablesize;
    Parsing.table=yytable;
    Parsing.check=yycheck;
    Parsing.error_function=parse_error;
    Parsing.names_const=yynames_const;
    Parsing.names_block=yynames_block }
let prog (lexfun : Lexing.lexbuf -> token) (lexbuf : Lexing.lexbuf) =
   (Parsing.yyparse yytables 1 lexfun lexbuf : Ast.cmd list)
