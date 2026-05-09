# Given a0, d and n, print the first n characters of an arithmetic sequence starting with a0 with difference d.
.data
	.word 10 	# n
	.word 0  	# a_0
	.word 2  	# d
.text
	lui t0, 0x10010
	lw a1, 0(t0) 		# n
	lw a0, 4(t0) 		# a_i
	lw a2, 8(t0) 		# d
	ori a7, zero, 1
loop:	ecall 			# Print a_i.
	add a0, a0, a2 		# Increment a_i.
	addi a1, a1, -1 	# Decrement index n.
	bne a1, zero, loop
	ori a7, zero, 10
	ecall
	
