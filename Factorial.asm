# Make an iterative function that returns the factorial of a number given as argument.
.text
	li a1, 10	# Load n in a1.
	jal ra, factorial
	li a7, 1
	ecall
	li a7, 10
	ecall
	
factorial:
	or a0, zero, a1		# Copy tha value of n from a1 to a0.
	addi a1, a1, -1 	# Decrement a1.
	bne a1, zero, loop 	# In case a1 was already 1, return early, otherwise go to loop. 
	jalr zero, ra, 0
loop:	mul a0, a0, a1 		# Multiply a1 into a0.
	addi a1, a1, -1 	# Decrement a1.
	bne a1, zero, loop
	jalr zero, ra, 0 	
	
