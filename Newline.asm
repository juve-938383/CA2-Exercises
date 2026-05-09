.text
	li a1, 10
loop:	or a0, zero, a1
	li a7, 1
	ecall
	jal ra, newline
	addi a1, a1, -1
	bne a1, zero, loop
	li a7, 10
	ecall
	
# Simple function that prints a newline.	
newline:
	li a0, 10	# Load in a0 the ASCII code for newline.
	li a7, 11	# Load in a7 the code to print an ASCII character.
	ecall
	jalr zero, ra, 0