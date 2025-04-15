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
  | VAR
  | PROC
  | SET
  | IF2
  | WHILE
  | CALL
  | VOID
  | ALLOC
  | LEN
  | NTH
  | VSET
  | VEC

val prog :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Ast.block
