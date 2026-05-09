# Find the average of the elements of an array.
# Assume the array length is a power of 2.
.data
	.word 8 # length
	.word 8, 16, 24, 32, 40, 48, 56, 64
.text
	lui t0, 0x10010
	lw a1, 0(t0)
	addi t0, t0, 4
	# Loop to sum into a0 the elements of the array.
sumLoop:lw a2, 0(t0)
	add a0, a0, a2
	addi a3, a3, 1
	addi t0, t0, 4
	bne a3, a1, sumLoop
	
	# For the final division, since we are working with integers 
	# and we have not studied a division operato, we will use shifting.
	# Shifting to the right by 1 is the equivalent to dividing by 2.
	# So we shift both the length and the sum in a0 unitl the length becomes 1.
	# This is equivalent to dividing the sum by the length. 
	ori a2, zero, 1 	# Store 1 in a2 to perform the check.
divLoop:srli a0, a0, 1
	srli a1, a1, 1
	bne a1, a2, divLoop 	# Check if length has reached 1.
	ori a7, zero, 1
	ecall
	ori a7, zero, 10
	ecall		
