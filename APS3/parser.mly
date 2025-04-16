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
%token VAR
%token PROC
%token SET
%token IF2
%token WHILE
%token CALL
%token VOID
%token ALLOC
%token LEN
%token NTH
%token VSET
%token VEC
%token RETURN


%type <Ast.expr> expr
%type <Ast.expr list> exprs
%type <Ast.cmd list> cmds
%type <Ast.block> prog
%type <Ast.def> def
%type <Ast.t> t
%type <Ast.t list> ts
%type <Ast.arg> arg
%type <Ast.arg list>args
%type <Ast.block> block
%type <Ast.lval> lval
%type <Ast.ret> ret

%start prog

%%
prog:  block  { $1 }
;

block: LBRA cmds RBRA { ASTBlock($2) };

cmds:
  stat                  { [ASTStat($1)] }
  | def PV cmds          {  [ASTdef($1,$3)] }
  | stat PV cmds        { [ASTcmd($1, $3)] }
  | ret                 {ASTRet}
;

ret: RETURN expr {ASTReturn($2)}


expr:
  NUM                   { ASTNum($1) }
| IDENT                 { ASTId($1) }
| LPAR IF expr expr expr RPAR    {ASTIf($3,$4,$5)}
| LPAR AND expr expr RPAR      {ASTAnd($3,$4)}
| LPAR OR expr expr RPAR         {ASTOr($3,$4)}
| LBRA args RBRA expr   {ASTFerm($2,$4)}
| LPAR expr exprs RPAR  { ASTApp($2, $3) }
| LPAR ALLOC expr RPAR {ASTAlloc($3)}
|LPAR LEN expr RPAR {ASTLen($3)}
|LPAR NTH expr expr RPAR {ASTNth($3,$4)}
|LPAR VSET expr expr expr RPAR {ASTVset($3,$4,$5)}
;

def:
  CONST IDENT t expr {ASTConst (ASTId($2), $3, $4)}
  |FUN IDENT t LBRA args RBRA expr {ASTFun(ASTId($2),$3,$5,$7)}
  |FUN REC IDENT t LBRA args RBRA expr {ASTFunRec(ASTId($3),$4,$6,$8)} 
  |VAR IDENT t {ASTVar(ASTId($2), $3)}
  |PROC IDENT LBRA args RBRA block { ASTProc(ASTId($2), $4, $6) }
  |PROC REC IDENT LBRA args RBRA block { ASTProcRec(ASTId($3), $5, $7) }
;

t:
  BOOL {ASTBool}
  |INT {ASTInt}
  | LPAR ts FLEC t RPAR {ASTtypesFleche($2,$4)} // t1*t2->t3
  |LPAR VEC t RPAR {ASTtypeTab($3)}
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
  | SET lval expr        { ASTSet($2, $3) }
  | IF2 expr block block {ASTIF2($2, $3, $4)}
  | WHILE expr block {ASTWhile($2, $3)}
  | CALL expr exprs { ASTCall($2, $3) }
;

lval:
  IDENT {ASTlvalVar(ASTId($1))}
  |LPAR NTH lval expr RPAR {ASTlvalTab($3,$4)}
;




exprs :
  expr       { [$1] }
| expr exprs { $1::$2 }
;





