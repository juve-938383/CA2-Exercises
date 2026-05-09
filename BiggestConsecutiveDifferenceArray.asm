# Find the biggest difference between two consecutive items in an array (i.e.: a[i+1] - a[i]).
# F. ex.: in the array [1,5,3], the biggest consecutive difference is 4 (between 1 and 5).
.data
	.word 5 # length
	.word 1, 3, 4, 7, 8
.text
	lui t0, 0x10010
	lw a1, 0(t0)
	# a2 will hold a[i] and a3 will hold a[i+1].
	lw a2, 4(t0)
	addi a1, a1, -1
	addi t0, t0, 8
loop:	lw a3, 0(t0)
	sub a4, a3, a2 		# Store the difference in a4.
	bgt a0, a4, skip 
	or a0, a4, zero 	# If a4 > a0, move the value of a4 to a0.
skip:	addi a1, a1, -1
	addi t0, t0, 4
	or a2, a3, zero 	# Move a3 to a2 for the next iteration.
	bne a1, zero, loop	
	ori a7, zero, 1
	ecall
	ori a7, zero, 10
	ecall
