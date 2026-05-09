# Make a recursive function that returns the factorial of a number given as argument.
.text
	li a0, 10 		# Load n to a0.
	jal ra, factorial 	# Call factorial.
	li a7, 1
	ecall
	li a7, 10
	ecall
	
factorial:
	bne a0, zero, recursive 	# If a0 != 0, call recursive.
	# We have reached the base case that a0 = 0, so we set it to 1 for the multiplication phase.
	li a0, 1 
	jalr zero, ra, 0

recursive:
	# Push the return address and current a0 to the stack and decrement a0.
	addi sp, sp, -4
	sw ra, 0(sp)
	addi sp, sp, -4
	sw a0, 0(sp)
	addi a0, a0, -1
	jal factorial 		# Call factorial
	
	# At this point factorial returns and we perform the product 
	# of the a0 we stored with the current value in a0.
	# So in the first return, a0 will hold 1 (see line 11),
	# and we multiply it with the a0 we have stored which is 1.
	# In the next iteration we multiply by 2 and so on until we reach n.
	lw t0, 0(sp) 		# Load the a0 we stored previously into to.
	addi sp, sp 4
	
	mul a0, a0, t0 		# Multiply our previous value of a0 (in t0) with the current value of a0 .
	# Load the return address from the stack and return.
	lw ra, 0(sp)
	addi sp, sp, 4
	jalr zero, ra, 0
	
