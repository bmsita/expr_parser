%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex();
void yyerror(const char *s);

typedef struct {
    char *column;
    char *table;
    char *where_col;
    int where_val;
} SQLQuery;

SQLQuery query;
%}

%union {
    char *str;
    int num;
}

%token <str> IDENTIFIER
%token <num> NUMBER
%token SELECT FROM WHERE EQ SEMICOLON

%start statement

%%
statement:
      SELECT IDENTIFIER FROM IDENTIFIER WHERE IDENTIFIER EQ NUMBER SEMICOLON
      {
          query.column = $2;
          query.table = $4;
          query.where_col = $6;
          query.where_val = $8;

          printf("\nParsed SQL Query:\n");
          printf("  SELECT column : %s\n", query.column);
          printf("  FROM table    : %s\n", query.table);
          printf("  WHERE %s = %d\n", query.where_col, query.where_val);
      }
    ;
%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    printf("Enter SQL Query (e.g., SELECT name FROM student WHERE id = 10;)\n> ");
    yyparse();
    return 0;
}
