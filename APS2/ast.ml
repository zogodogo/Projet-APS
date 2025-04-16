type t=
  ASTBool
  |ASTInt
  |ASTVoid
  |ASTtypesFleche of t list * t
  |ASTtypeTab of t
 

type expr =
  ASTNum of int
| ASTId of string
| ASTApp of expr * expr list
| ASTIf of expr * expr * expr
| ASTAnd of expr * expr
| ASTOr of expr * expr
| ASTFerm of arg list * expr
|ASTAlloc of expr
|ASTLen of expr
|ASTNth of expr * expr
|ASTVset of expr * expr * expr

and arg=
  ASTArg of expr * t    

and stat =
    ASTEcho of expr
      |ASTSet of lval * expr
      |ASTIF2 of expr * block * block
      |ASTWhile of expr * block
      |ASTCall of expr * expr list
  

and def= 
  ASTConst of expr * t * expr
  | ASTVar of expr * t
  | ASTFun of expr * t * arg list *expr
  | ASTFunRec of expr * t *arg list *expr
  | ASTProc of expr * arg list * block
  | ASTProcRec of  expr * arg list * block

and cmd =
    ASTStat of stat
  | ASTdef of def * cmd list
  | ASTcmd of stat * cmd list

and block = 
  ASTBlock of cmd list

and lval =
  ASTlvalVar of expr 
  | ASTlvalTab of lval * expr