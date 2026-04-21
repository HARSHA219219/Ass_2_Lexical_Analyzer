Instructions to Compile and Run MiniC Lexical Analyzer

1. Compile the Program
	Using Makefile:

	make

	OR manually:

	flex minic.l
	gcc lex.yy.c -o minic -lfl

   This will generate the executable file: minic


2. Run the Program

	To run with input from a test case:

	./minic < Inputs/test_case_1.c


3. Generate Output File

	To redirect output into a file:

	./minic < Inputs/test_case_1.c > Outputs/test_1_Output.txt