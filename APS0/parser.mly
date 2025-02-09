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
prog: LBRA cmds RBRA    { $2 }
;

cmds:
  stat                  { [ASTStat($1)] }
  |def PV cmds          {  [ASTdef($1,$3)] } 
;

expr:
  NUM                   { ASTNum($1) }
| IDENT                 { ASTId($1) }
| LPAR IF expr expr expr RPAR    {ASTIf($3,$4,$5)}
| LPAR AND expr expr RPAR      {ASTAnd($3,$4)}
| LPAR OR expr expr RPAR         {ASTOr($3,$4)}
| LBRA args RBRA expr   {ASTFerm($2,$4)}
| LPAR expr exprs RPAR  { ASTApp($2, $3) }
;

def:
  CONST IDENT t expr {ASTConst (ASTId($2), $3, $4)}
  |FUN IDENT t LBRA args RBRA expr {ASTFun(ASTId($2),$3,$5,$7)}
  |FUN REC IDENT t LBRA args RBRA expr {ASTFunRec(ASTId($3),$4,$6,$8)} //Problème ?
;

t:
  BOOL {ASTBool}
  |INT {ASTInt}
  | LPAR ts FLEC t RPAR {ASTtypesFleche($2,$4)} // t1*t2->t3
;

ts:
   t          {[$1]}
  | t ETOI ts {$1::$3} // Problème ?
;

arg:
  IDENT DP t {ASTArg(ASTId($1),$3)}
;

args:
  arg  {[$1]}
  |arg VIR args {$1::$3}
;

stat:
  ECHO expr             { ASTEcho($2) }
;



exprs :
  expr       { [$1] }
| expr exprs { $1::$2 }
;





