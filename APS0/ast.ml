type t=
  ASTBool
  |ASTInt
  |ASTtypes of t list * t  

type expr =
  ASTNum of int
| ASTId of string
| ASTApp of expr * expr list
| ASTIf of expr * expr * expr
| ASTAnd of expr * expr
| ASTOr of expr * expr
|ASTFerm of arg * expr
and arg=
  ASTArg of expr * t         
  |ASTArgs of expr list   

type stat =
    ASTEcho of expr

type def=
  ASTConst of expr * t * expr
  |ASTFun of expr * t *arg *expr

type cmd =
    ASTStat of stat
  | ASTdef of def * cmd list



