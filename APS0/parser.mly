%{

open Ast

%}
  
%token <int> NUM
%token <string> IDENT
%token LPAR RPAR 
%token LBRA RBRA
%token PV
%token DP
%token VIR
%token ETOI
%token FLEC
%token CONST
%token FUN 
%token REC
%token ECHO
%token IF
%token AND
%token OR
%token BOOL
%token INT


%type <Ast.expr> expr
%type <Ast.expr list> exprs
%type <Ast.cmd list> cmds
%type <Ast.cmd list> prog
%type <Ast.def> def
%type <Ast.t> t
%type <Ast.t list> ts
%type <Ast.arg> arg
%type <Ast.arg list>args

%start prog

%%
prog: LBRA cmds RBRA    { [$2] }
;

cmds:
  stat                  { ASTStat($1) }
  |def PV cmds          {  ASTdef($1,$3)} 
;

def:
  CONST IDENT t expr {ASTConst ($2,$3,$4)}
  |FUN IDENT t arg expr {ASTFun($2,$3,$4,$5)}
  |FUN REC IDENT t arg expr {ASTFun($3,$4,$5,$6)} //Problème ?
;

t:
  BOOL {ASTBool}
  |INT {ASTInt}
  | ts FLEC t {ASTTypes($1,$3)} // t1*t2->t3
;

ts:
   t ETOI t {ASTTypes($1,$3)} // Problème ?
;

arg:
  IDENT DP t {ASTArg($1,$3)}
;

args:
  |arg VIR args {ASTArgs($1,$3)}
;

stat:
  ECHO expr             { ASTEcho($2) }
;

expr:
  NUM                   { ASTNum($1) }
| IDENT                 { ASTId($1) }
| IF expr expr expr     {ASTIf($2,$3,$4)}
| AND expr expr         {ASTAnd($2,$3)}
| OR expr expr          {ASTOr($2,$3)}
| LBRA args RBRA expr   {ASTFerm($2,$4)}
| LPAR expr exprs RPAR  { ASTApp($2, $3) }
;

exprs :
  expr       { [$1] }
| expr exprs { $1::$2 }
;





(*14.5 + ANGLAIS ~ 13   -> 13.75
5.2 + PROJET ~ 10 -> 7.2
10.25 -> 10.25
12.88 -> 12.88
2.02 + ER2~7 + Projet~12 ->7.92 



14.5 + ANGLAIS ~ 8 -> 11.25
7.7 + PROJET ~ 8 -> 9.3
7->7
5.98 ->5.98
3.15 + ER2~8+Projet~10-> 9.15*) 