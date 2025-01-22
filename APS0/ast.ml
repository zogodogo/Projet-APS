type expr =
    ASTNum of int
  | ASTId of string
  | ASTApp of expr * expr list
  | ASTIf of expr * expr * expr
  | ASTAnd of expr * expr
  | ASTOr of expr * expr
  |ASTFerm of arg * expr

type stat =
    ASTEcho of expr
      
type cmd =
    ASTStat of stat
  | ASTdef of def * cmd list




type def=
  ASTConst of ASTId * t * expr
  |ASTFun of ASTId * t *arg *expr



type t=
  ASTBool
  |ASTInt
  |ASTtypes of t list * t (*Types -> Type *)


type arg=
  ASTArg of ASTId * t
  |ASTArgs of ASTArg * ASTArg list
  


