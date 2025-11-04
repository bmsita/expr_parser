%{
#include "sql_parser.tab.h"   // Include Bison-generated tokens
#include <string.h>
#include <stdlib.h>
%}

%%
[ \t\n]+                ;               // Skip whitespace

SELECT                  { return SELECT; }
FROM                    { return FROM; }
WHERE                   { return WHERE; }

[A-Za-z_][A-Za-z0-9_]*  { yylval.str = strdup(yytext); return IDENTIFIER; }

[0-9]+                  { yylval.num = atoi(yytext); return NUMBER; }

"="                     { return EQ; }
";"                     { return SEMICOLON; }

.                       { /* ignore unknown characters */ }

%%
int yywrap(void) { return 1; }
