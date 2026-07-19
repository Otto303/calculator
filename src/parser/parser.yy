%skeleton "lalr1.cc"
%require "3.2"

/* Use C++ variants for semantic values instead of a traditional C union */
%define api.value.type variant
%define api.token.constructor

/* Enable location tracking */
%locations

/* Pass the driver to both yylex and yyparse */
%param { Driver& driver }

%code requires {
    class Driver;
}

%{
#include <iostream>
#include <cmath>
#include "../driver/driver.hh"
%}

/* Declare tokens with types directly */
%token <double> NUMBER
%token PLUS MINUS MULTIPLY DIVIDE LPAREN RPAREN NEWLINE

/* Operator Precedence */
%left PLUS MINUS
%left MULTIPLY DIVIDE

/* Types for non-terminals */
%type <double> expression

%%

calculation:
    /* empty */
    | calculation line
    ;

line:
    NEWLINE
    | expression NEWLINE { std::cout << "Result: " << $1 << std::endl; }
    ;

expression:
    NUMBER                            { $$ = $1; }
    | expression PLUS expression      { $$ = $1 + $3; }
    | expression MINUS expression     { $$ = $1 - $3; }
    | expression MULTIPLY expression  { $$ = $1 * $3; }
    | expression DIVIDE expression    {
                                        if ($3 == 0) {
                                            error(@3, "Division by zero!");
                                            $$ = 0;
                                        } else {
                                            $$ = $1 / $3;
                                        }
                                      }
    | LPAREN expression RPAREN        { $$ = $2; }
    ;

%%

void yy::parser::error(const yy::location& loc, const std::string& s) {
    std::cerr << "Error at " << loc << ": " << s << std::endl;
}
