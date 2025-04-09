type t=
  ASTBool
  |ASTInt
    |ASTVoid
  |ASTtypesFleche of t list * t 

type expr =
  ASTNum of int
| ASTId of string
| ASTApp of expr * expr list
| ASTIf of expr * expr * expr
| ASTAnd of expr * expr
| ASTOr of expr * expr
| ASTFerm of arg list * expr

and exprp = 
  ASTExprp of expr
  |ASTExprpAdr of expr

and arg=
  ASTArg of expr * t    

and argp=
  ASTArgp of expr * t
  |ASTArgpAdr of expr * t


and stat =
    ASTEcho of expr
      |ASTSet of expr * expr
      |ASTIF2 of expr * block * block
      |ASTWhile of expr * block
      |ASTCall of expr * exprp list
  

and def= 
  ASTConst of expr * t * expr
   |ASTVar of expr * t
  |ASTFun of expr * t * arg list *expr
  |ASTFunRec of expr * t *arg list *expr
  |ASTProc of expr * argp list * block
  |ASTProcRec of  expr * argp list * block

and cmd =
    ASTStat of stat
  | ASTdef of def * cmd list
  | ASTcmd of stat * cmd list

and block = 
  ASTBlock of cmd list
   