%{
#include <iostream>
#include <cstdlib>
#include "../driver/driver.hh"
#include "parser.tab.hh"

#define YY_USER_ACTION driver.location.columns(yyleng);
#define yyterminate() return yy::parser::make_YYEOF(driver.location)
%}

%option noyywrap nounput noinput batch

%%

%{
    driver.location.step();
%}

[0-9]+(\.[0-9]+)? {
    double val = std::atof(yytext);
    return yy::parser::make_NUMBER(val, driver.location);
}

"+"     { return yy::parser::make_PLUS(driver.location); }
"-"     { return yy::parser::make_MINUS(driver.location); }
"*"     { return yy::parser::make_MULTIPLY(driver.location); }
"/"     { return yy::parser::make_DIVIDE(driver.location); }
"("     { return yy::parser::make_LPAREN(driver.location); }
")"     { return yy::parser::make_RPAREN(driver.location); }
"\n"    {
            auto ret = yy::parser::make_NEWLINE(driver.location);
            driver.location.lines(1);
            return ret;
        }
[ \t]   { driver.location.step(); /* Skip whitespace */ }
.       { std::cerr << "Unknown character: " << yytext << std::endl; }

%%
