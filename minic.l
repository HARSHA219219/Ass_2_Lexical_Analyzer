%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int line_number = 1;
int column_number = 1;
int token_number = 1;

int total_tokens = 0;
int keyword_count = 0;
int identifier_count = 0;
int int_count = 0;
int float_count = 0;
int string_count = 0;
int char_count = 0;
int operator_count = 0;
int punctuator_count = 0;
int invalid_count = 0;

int invalid_identifier_count = 0;
int unterminated_string_count = 0;

#define MAX_SYMBOLS 1000

struct symbol {
    char name[100];
    int first_line;
};

struct symbol symbol_table[MAX_SYMBOLS];
int symbol_count = 0;

void add_symbol(char *name) {
    for(int i=0;i<symbol_count;i++){
        if(strcmp(symbol_table[i].name,name)==0)
            return;
    }
    strcpy(symbol_table[symbol_count].name,name);
    symbol_table[symbol_count].first_line = line_number;
    symbol_count++;
}

const char *keywords[] = {
    "int","long","short","float","double","char","void",
    "if","else","while","do","for","switch","case","default",
    "break","continue","return","struct","sizeof",
    NULL
};

int is_keyword(char *str) {
    int i = 0;
    while (keywords[i] != NULL) {
        if (strcmp(str, keywords[i]) == 0)
            return 1;
        i++;
    }
    return 0;
}

void print_token(char *type, char *lexeme) {
    printf("%-5d %-20s %-20s %-8d %-8d %-8lu\n",
           token_number++, type, lexeme,
           line_number, column_number, strlen(lexeme));

    column_number += strlen(lexeme);
    total_tokens++;
}
%}

%x COMMENT

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
HEX         0[xX][0-9a-fA-F]+
INT         {DIGIT}+
FLOAT       {DIGIT}+\.{DIGIT}+([eE][+-]?{DIGIT}+)?
CHARCONST   \'(\\.|[^\\\'])\'
STRINGCONST \"([^\\\"\n]|\\.)*\"

%%

"//".*                     { column_number += strlen(yytext); }

"/*"                       { BEGIN(COMMENT); }
<COMMENT>[^*\n]*           { column_number += strlen(yytext); }
<COMMENT>"*"+[^*/]*        { column_number += strlen(yytext); }
<COMMENT>"*/"              { BEGIN(INITIAL); column_number += 2; }
<COMMENT>\n                { line_number++; column_number = 1; }

<<EOF>> {
    if (YY_START == COMMENT) {
        printf("Error: Unclosed comment at line %d\n", line_number);
        invalid_count++;
    }
    return 0;
}

\n { line_number++; column_number = 1; }

\"([^\\\"\n]|\\.)*\n {
    print_token("UNTERMINATED_STRING", yytext);
    unterminated_string_count++;
    invalid_count++;
    line_number++;
    column_number = 1;
}

{FLOAT} {
    print_token("FLOAT_LITERAL", yytext);
    float_count++;
}

{HEX} {
    print_token("INTEGER_LITERAL", yytext);
    int_count++;
}

[0-9]+[a-zA-Z_][a-zA-Z0-9_]* {
    print_token("INVALID_IDENTIFIER", yytext);
    invalid_identifier_count++;
    invalid_count++;
}

{INT} {
    print_token("INTEGER_LITERAL", yytext);
    int_count++;
}

{CHARCONST} {
    print_token("CHAR_LITERAL", yytext);
    char_count++;
}

{STRINGCONST} {
    print_token("STRING_LITERAL", yytext);
    string_count++;
}

{ID} {
    if (is_keyword(yytext)) {
        print_token("KEYWORD", yytext);
        keyword_count++;
    } else {
        print_token("IDENTIFIER", yytext);
        identifier_count++;
        add_symbol(yytext);
    }
}

"<=>"|"<="|">="|"=="|"!="|"++"|"--"|"&&"|"||" {
    print_token("OPERATOR", yytext);
    operator_count++;
}

[+\-*/%=<>!&|^~.] {
    print_token("OPERATOR", yytext);
    operator_count++;
}

[(){}\[\];,:] {
    print_token("PUNCTUATOR", yytext);
    punctuator_count++;
}

[ \t\r]+ { column_number += strlen(yytext); }

. {
    print_token("INVALID_TOKEN", yytext);
    invalid_count++;
}

%%

int main() {


    printf("%-5s %-20s %-20s %-8s %-8s %-8s\n",
           "S.No","TOKEN","LEXEME","ROW","COL","LEN");
    printf("--------------------------------------------------------------------------\n");

    yylex();

    printf("\n=========== SYMBOL TABLE ===========\n");
    printf("%-20s %-10s\n","Identifier","First Line");
    printf("------------------------------------\n");
    for(int i=0;i<symbol_count;i++) {
        printf("%-20s %-10d\n",
               symbol_table[i].name,
               symbol_table[i].first_line);
    }

    printf("\n===== LEXICAL ANALYSIS SUMMARY =====\n");
    printf("Total Tokens              : %d\n", total_tokens);
    printf("Keywords                  : %d\n", keyword_count);
    printf("Identifiers               : %d\n", identifier_count);
    printf("Integer Literals          : %d\n", int_count);
    printf("Float Literals            : %d\n", float_count);
    printf("String Literals           : %d\n", string_count);
    printf("Character Literals        : %d\n", char_count);
    printf("Operators                 : %d\n", operator_count);
    printf("Punctuators               : %d\n", punctuator_count);
    printf("Invalid Identifiers       : %d\n", invalid_identifier_count);
    printf("Unterminated Strings      : %d\n", unterminated_string_count);
    printf("Total Invalid Tokens      : %d\n", invalid_count);

    return 0;
}
