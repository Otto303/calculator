TARGET = calculator
LEXER = src/parser/lex.yy.cc
PARSER = src/parser/parser.tab.cc
PARSER_HEADER = src/parser/parser.tab.hh

SRC = src/main.cc				\
		src/driver/driver.cc	\
		${PARSER}				\
		${LEXER}
OBJ = ${SRC:.cc=.o}

.PHONY: all clean

all: ${TARGET}

${TARGET}: ${PARSER} ${LEXER} ${OBJ}
	${CXX} -o ${TARGET} ${OBJ}

${PARSER}:
	bison -H -o ${PARSER} src/parser/parser.yy

${LEXER}:
	flex -o ${LEXER} src/parser/lex.ll

clean:
	${RM} ${TARGET} ${OBJ} ${LEXER} ${PARSER} ${PARSER_HEADER} src/parser/location.hh
