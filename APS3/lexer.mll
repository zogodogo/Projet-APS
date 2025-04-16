{
  open Parser       
  exception Eof

}
rule token = parse
    [' ' '\t' '\n']       { token lexbuf } (*Gestion des espaces, tabulations, etc *)
  | '['              { LBRA } 
  | ']'              { RBRA }
  | '('              { LPAR }
  | ')'              { RPAR }
  | ';'              { PV }
  | ':'              { DP }
  | ','              { VIR }
  | '*'              { ETOI }
  | "->"              { FLEC }
  | "CONST"           { CONST } 
  | "FUN"           { FUN } 
  | "REC"           { REC } 
  | "ECHO"           { ECHO }
  | "if"           { IF } 
  | "and"           { AND } 
  | "or"           { OR } 
  | "bool"           { BOOL } 
  | "int"           { INT } 
  | "VAR"            { VAR }
  | "PROC"           { PROC }
  | "IF"              { IF2 }
  | "WHILE"           { WHILE }
  | "CALL"            { CALL }
  | "SET"             { SET }
  | "void"            { VOID }
  |"alloc"            {ALLOC}
  |"len"              {LEN}
  |"nth"              {NTH}
  |"vset"             {VSET}
  |"vec"              {VEC}
  |"RETURN"           {RETURN}
  | ('-')?['0'-'9']['0'-'9']* as lxm { NUM(int_of_string lxm) }
  | ['a'-'z' 'A'-'Z']['a'-'z''A'-'Z''0'-'9']* as lxm { IDENT(lxm) }
  | eof              { raise Eof }



