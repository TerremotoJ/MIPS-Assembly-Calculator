
	.text

main:

	#Print welcome message
	li $v0, 4
	la $a0, welcome
	syscall

	addi $s0, $0, 0 #Index counter for ArrayInt
	addi $s1, $0, 0 #Index counter for ArrayChar
	addi $s5, $0, 0 #Results counter

	jal menu		#Jump and link to the main menu

menu:

	#Print the main menu
	li $v0, 4
	la $a0, TextoMenu1
	syscall
	
	#Read the user's choice
	li $v0, 5
	syscall
	move $t0, $v0 								#Store user's choice in register $t0
	
	#The chosen option is compared against the numbers corresponding to each menu entry
	
	beq $t0, 1, AntesOperacaoAritmetica			#Option 1
	beq $t0, 2, Factorial						#Option 2
	beq $t0, 3, Fibonacci						#Option 3
	beq $t0, 4, Listagens						#Option 4
	beq $t0, 5, Terminar						#Option 5

	jr $ra


#Procedure: BeforeArithmeticOperation
#Description: Saves $ra on the stack and jumps to the arithmetic operations menu.
AntesOperacaoAritmetica:

	sub $sp, $sp, 4 							#Reserve space on the stack to save $ra
	sw $ra, 0($sp)								#Save $ra
	jal OperacaoAritmetica 						#Jump and link to the arithmetic operations menu


#Procedure: ArithmeticOperation
#Description: Menu with 4 options to perform an arithmetic operation
OperacaoAritmetica:

	#Print the arithmetic operations menu
	li $v0, 4
	la $a0, TextoMenu2
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0 								#Store user's choice in register $t0
	
	#The chosen option is compared against the numbers corresponding to each menu entry
	
	beq $t0, 1, Adicao							#Option 1
	beq $t0, 2, Subtracao						#Option 2
	beq $t0, 3, Multiplicacao					#Option 3
	beq $t0, 4, Divisao							#Option 4
	beq $t0, 5, Retornar						#Option 5

	jr $ra


#Procedure: Addition
#Description: Adds $t0 and $t1, storing the result in $t2.
Adicao:

	addi $t2, $t2, 0 							#Reset $t2 to zero to clear any stale value

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum1
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum2
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t1, $v0
	
	add $t2, $t0, $t1 	#Adição
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#Print the first number ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "+" symbol
	li $v0, 4
	la $a0, symbolSoma
	syscall
	

	
	#Print the second number ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
		
	addi $s0, $s0, 4
	sw $t2, ArrayInt($s0)
	
	#Print the result ($t2)
	li $v0, 1
	move $a0, $t2
	syscall
	
	addi $s5, $s5, 1
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#index 0
	addi $s0, $s0, 4
	sw $t0, ArrayInt($s0)

	#index 1
	addi $s0, $s0, 4
	sw $t1, ArrayInt($s0)
	
	#index 3	
	addi $s0, $s0, 4
	sw $t2, ArrayInt($s0)

	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '+'
	sb $t9, ArrayChar($s1)

	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '='
	sb $t9, ArrayChar($s1)
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	jr $ra 						#Return to the arithmetic operations menu


#Procedure: Subtraction
#Description: Subtracts $t1 from $t0, storing the result in $t2.
Subtracao:

	addi $t2, $t2, 0 			#Reset $t2 to zero to clear any stale value

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum1
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum2
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t1, $v0
	
	sub $t2, $t0, $t1 			#Subtração
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#Print the first number ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "-" symbol
	li $v0, 4
	la $a0, symbolSubt
	syscall
	
	#Print the second number ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
	

	
	#Print the result ($t2)
	li $v0, 1
	move $a0, $t2
	syscall
	
	addi $s5, $s5, 1
	
	#index 0
	addi $s0, $s0, 4
	sw $t0, ArrayInt($s0)

	#index 1
	addi $s0, $s0, 4
	sw $t1, ArrayInt($s0)
	
	#index 3	
	addi $s0, $s0, 4
	sw $t2, ArrayInt($s0)

	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '-'
	sb $t9, ArrayChar($s1)
	
	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '='
	sb $t9, ArrayChar($s1)
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	jr $ra 						#Return to the arithmetic operations menu


#Procedure: Multiplication
#Description: Multiplies $t0 and $t1, storing the result in $t2.
Multiplicacao:

	addi $t2, $0, 0 			#Reset $t2 to zero to clear any stale value

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum1
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum2
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t1, $v0
	
	mult $t0, $t1 				#Multiplication
	mflo $t2 					#Copy the lo register content to $t2
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the first number ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "*" symbol
	li $v0, 4
	la $a0, symbolMult
	syscall
	
	#Print the second number ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
	
	
	#Print the result ($t2)
	li $v0, 1
	move $a0, $t2
	syscall
	
	addi $s5, $s5, 1
	
	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '*'
	sb $t9, ArrayChar($s1)
	
	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '='
	sb $t9, ArrayChar($s1)

	#index 0
	addi $s0, $s0, 4
	sw $t0, ArrayInt($s0)

	#index 1
	addi $s0, $s0, 4
	sw $t1, ArrayInt($s0)
	
	#index 3	
	addi $s0, $s0, 4
	sw $t2, ArrayInt($s0)
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	jr $ra 							#Return to the arithmetic operations menu


#Procedure: Division
#Description: Divides $t0 by $t1, storing the quotient in $t2. Also offers an option to display the remainder.
Divisao:

	addi $t2, $0, 0 				#Reset $t2 to zero to clear any stale value

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum1
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0

	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum2
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t1, $v0
	
	div $t0, $t1					#Division
	mflo $t2						#Copy the lo register content to $t2

	#Print the first number ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "/" symbol
	li $v0, 4
	la $a0, symbolDivi
	syscall
	
	#Print the second number ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
	

	
	#Print the result ($t2)
	li $v0, 1
	move $a0, $t2
	syscall
	
	addi $s5, $s5, 1
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#Print the prompt asking if the user wants to see the division remainder
	li $v0, 4
	la $a0, QuerResto
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0
	
	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '/'
	sb $t9, ArrayChar($s1)
	
	#store operator in ArrayChar
	addi $s1, $s1, 1
	la $t9, '='
	sb $t9, ArrayChar($s1)

	#index 0
	addi $s0, $s0, 4
	sw $t0, ArrayInt($s0)

	#index 1
	addi $s0, $s0, 4
	sw $t1, ArrayInt($s0)
	
	#index 3	
	addi $s0, $s0, 4
	sw $t2, ArrayInt($s0)
	
	beq $t0, 1, Resto					#Option 1
	beq $t0, 2, OperacaoAritmetica		#Option 2
	
	jr $ra 								#Return to the arithmetic operations menu


#Procedure: Remainder
#Description: After division, displays the remainder stored in $t3.
Resto:
	
	addi $t3, $0, 0 					#Reset $t2 to zero to clear any stale value
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	mfhi $t3							#Copy the hi register content to $t3
	
	#Print the remainder label string
	li $v0, 4
	la $a0, resto
	syscall
	
	#Print the result ($t3)
	li $v0, 1
	move $a0, $t3
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 								#Return to the arithmetic operations menu


#Procedure: Return
#Description: Restores the $ra saved on the stack and jumps back to the main menu.
Retornar:

	lw $ra, 0($sp) 						#Restore $ra from the stack
	addi $sp, $sp, 4 					#Update the stack pointer
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	jr $ra 								#Return to the main menu


#Procedure: Factorial
#Description: Computes the factorial of $t0, storing the result in $t1.
Factorial:

	addi $t5, $0, 0						#Reset $t5 to zero to clear any stale value

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum1
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0
	
	addi $t1, $0, 1 					#Result accumulator
	addi $t2, $0, 1 					#Counter
	
	slt $t5, $t0, $0 					#If the user's input is less than 0, $t5 is set to 1
	beq $t5, 1, erroFactorial 			#If $t5 is 1, branch to "erroFactorial"
	beq $t0, 0, ResultadoFactorial_0 	#If the user input ($t0) is 0, branch to "ResultadoFactorial_0"
	beq $t0, 1, ResultadoFactorial_1 	#If the user input ($t0) is 1, branch to "ResultadoFactorial_1"
	
	sub $sp, $sp, 4 					#Reserve space on the stack to save $ra
	sw $ra, 0($sp) 						#Save $ra
	
	jal LoopFactorial 					#Jump and link to "LoopFactorial"
	
	lw $ra, 0($sp) 						#Restore $ra from the stack
	addi $sp, $sp, 4 					#Update the stack pointer
	
	#Print the user's input ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "!" symbol
	li $v0, 4
	la $a0, symbolFact
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
	
	#Print the result ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 								#Return to the main menu


#Procedure: FactorialLoop
#Description: Iterative loop that computes the factorial.
LoopFactorial:
	
	addi $t2, $t2, 1 			#Increment the counter by 1
	mult $t1, $t2 				#Multiplication
	mflo $t1 					#Copy the hi register content to $t3
	bne $t2, $t0, LoopFactorial #While $t2 != $t0, repeat the loop

	jr $ra 						#Return to the "Factorial" procedure


#Procedure: FactorialResult_0
#Description: If the user enters 0, the result is set to 1 because 0! = 1.
ResultadoFactorial_0:

	addi $t1, $0, 1 			#Set result to 1 because 0! = 1

	#Print the user's input ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "!" symbol
	li $v0, 4
	la $a0, symbolFact
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
	
	#Print the result ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 						#Return to the main menu


#Procedure: FactorialResult_1
#Description: If the user enters 1, the result is set to 1 because 1! = 1.
ResultadoFactorial_1:

	addi $t1, $0, 1 			#Set result to 1 because 1! = 1

	#Print the user's input ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#Print the string containing the "!" symbol
	li $v0, 4
	la $a0, symbolFact
	syscall
	
	#Print the string containing the "=" symbol
	li $v0, 4
	la $a0, symbolIgual
	syscall
	
	#Print the result ($t1)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 							#Return to the main menu


#Procedure: FactorialError
#Description: If the input is negative, display an error message.
erroFactorial:
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the error message string
	li $v0, 4
	la $a0, mensagemErro
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 							#Return to the main menu


#Procedure: Fibonacci
#Description: Computes and prints N terms of the Fibonacci sequence.
Fibonacci:

	addi $t5, $0, 0					#Reset $t5 to zero to clear any stale value

	#Print the number prompt
	li $v0, 4
	la $a0, InsertNum1
	syscall
	
	#Read and store the user's choice
	li $v0, 5
	syscall
	move $t0, $v0
	
	beq $t0, 0, ResultadoFibonacci_0 #If the user input ($t0) is 0, branch to "ResultadoFibonacci_0"
	slt $t5, $t0, $0				 #If the user's input is less than 0, $t5 is set to 1
	beq $t5, 1, erroFibonacci		 #If $t5 is 1, branch to "erroFibonacci"
	
	addi $t1, $0, 0 				 #term n-2
	addi $t2, $0, 1 				 #term n-1
	addi $t3, $0, 1 				 #counter

	#Print the first term (0)
	li $v0, 1
	move $a0, $t1
	syscall
	
	#Print a space character
	li $v0, 4			
	la $a0, spaceFibonacci		
	syscall


#Procedure: FibonacciLoop
#Description: Iterative loop that computes each Fibonacci term.
LoopFibonacci:

	slt $t5, $t0, $t3				#If the user's input is less than 0, $t5 is set to 1
	beq $t5, 1, FimLoopFibonacci	#If $t5 is 1, branch to "FimLoopFibonacci"
	
	#Print the current Fibonacci term ($t2)
	li $v0, 1
	move $a0, $t2			
	syscall
	
	#Print a space character
	li $v0, 4
	la $a0, spaceFibonacci		
	syscall
	
	#Advance the Fibonacci sequence: t4 = t1 + t2, shift
	add $t4, $t1, $t2
	move $t1, $t2
	move $t2, $t4
	addi $t3, $t3, 1
	
	j LoopFibonacci					#Jump back to loop start


#Procedure: FibonacciLoopEnd
#Description: Exits the Fibonacci loop and returns to the main menu.
FimLoopFibonacci:
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 							#Return to the main menu


#Procedure: FibonacciResult_0
#Description: If the user enters 0, only print term F(0) = 0.
ResultadoFibonacci_0:

	addi $t0, $0, 0 				#Only F(0) = 0 is printed
	
	#Print the term ($t0)
	li $v0, 1
	move $a0, $t0
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 							#Return to the main menu


#Procedure: FibonacciError
#Description: If the input is negative, display an error message.
erroFibonacci:
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	#Print the error message string
	li $v0, 4
	la $a0, mensagemErro
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall
	
	jr $ra 							#Return to the main menu


#Procedure: Listing
#Description: Displays a list of all arithmetic operations performed in the current session.
Listagens:

	addi $s3, $zero, 0 				#counter
	#addi $t5, $s5, 0  #operation count (unused)
    addi $s0, $zero, 0 				#reset the index
	addi $s1, $zero, 0 				#reset the index dos arrays

	
	li $v0, 4
	la $a0, lista
	syscall
	

#Procedure: ArrayLoop
#Description: Loop that iterates through and prints each recorded operation.
loopArray:


	slt $t4, $s3, $s5 				#if s3 < s5 (s5 holds the total operation count)
	beq $t4, $0, sairloop 			#if s3 is not less than s5, branch to sairloop (exit)
	
	addi $s0, $s0, 4 				#advance word-aligned index by 4 bytes (1-based)
	lw $t0, ArrayInt($s0) 			#load next operand from ArrayInt into $t0
	
	li $v0, 1
 	move $a0, $t0
	syscall
	
	#32 is the ASCII code for space — print a space
	li $a0, 32
	li $v0, 11  					#syscall 11 = print character (ASCII 32 = space)
	syscall


	#store operator in ArrayChar
	addi $s1, $s1, 1
	lb $t9, ArrayChar($s1)
	li $v0, 11
	move $a0, $t9
	syscall


	#32 is the ASCII code for space — print a space
	li $a0, 32
	li $v0, 11  					#syscall 11 = print character (ASCII 32 = space)
	syscall
	
	addi $s0, $s0, 4 # advance word-aligned index by 4 bytes
	lw $t0, ArrayInt($s0)  # load next value from ArrayInt into $t0
	li $v0, 1
 	move $a0, $t0
	syscall

	#32 is the ASCII code for space — print a space
	li $a0, 32
	li $v0, 11  					#syscall 11 = print character (ASCII 32 = space)
	syscall

	#store operator in ArrayChar
	addi $s1, $s1, 1
	lb $t9, ArrayChar($s1)
	li $v0, 11
	move $a0, $t9
	syscall


	#32 is the ASCII code for space — print a space
	li $a0, 32
	li $v0, 11  					#syscall 11 = print character (ASCII 32 = space)
	syscall

	addi $s0, $s0, 4 				#advance word-aligned index by 4 bytes (1-based)
	lw $t0, ArrayInt($s0)  			#load next operand from ArrayInt into $t0
	li $v0, 1
 	move $a0, $t0
	syscall
	

	addi $s3, $s3, 1 				#Counter ++;
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	j loopArray 					#Jump back to loop start


#Procedure: ExitLoop
#Description: Exit point for the listing loop.
sairloop:
	
	#\n
	li $v0, 4
	la $a0, SpaceLine
	syscall

	jr $ra 							#Return to the main menu


#Procedure: Terminate
#Description: Terminates the program.
Terminar:

	#Exit the program
	li $v0, 10
	syscall


.data

#### STRINGS ####

welcome: .asciiz "Welcome to the program!\n\n"
TextoMenu1: .asciiz "MENU\n\n1. Arithmetic Operations.\n2. Factorial.\n3. Fibonacci Series.\n4. Operation History.\n\n5. Exit.\n\nChoice ->"
TextoMenu2: .asciiz "\n\nARITHMETIC OPERATIONS\n\n1. Addition.\n2. Subtraction.\n3. Multiplication.\n4. Division.\n\n5. Return.\n\nChoice ->"
SpaceLine: .asciiz "\n"
InsertNum1: .asciiz "Enter a number -> "
InsertNum2: .asciiz "Enter another number -> "
QuerResto: .asciiz "Would you like to see the remainder?\n\nEnter 1 to see the remainder or 2 to return -> "
resto: .asciiz "The remainder of your division is -> "
factorio: .asciiz "! = "
fibonacci: .asciiz "Your Fibonacci sequence -> "
lista: .asciiz "Operation history for this session:\n\n"
spaceFibonacci: .asciiz " "
symbolSoma: .asciiz " + "
symbolSubt: .asciiz " - "
symbolMult: .asciiz " * "
symbolDivi: .asciiz " / "
symbolIgual: .asciiz " = "
symbolFact: .asciiz " ! "
mensagemErro: .asciiz "The submitted number is not accepted."

#### ARRAYS ####

ArrayInt: .align 2
		  .space 400
ArrayChar: .space 500