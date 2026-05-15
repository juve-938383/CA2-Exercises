# Count the number of times an element appears in a linked list.

.data
	.word 4
	list:	.word n01
	n01:	.word  7, n02
	n02:	.word  4, n03
	n03:	.word -2, n04
	n04:	.word  4, n05
	n05:	.word -3, 0
	
.text
	lui t0, 0x10010
	lw a1, 0(t0)		# Load the element we are looking for in register a1.
	lw t0, 4(t0)		# Load first node.
loop:	lw t1, 0(t0)		# Load the element of the node in register t1.
	bne t1, a1, skip	# If r[t1] == r[a1], increment count, otherwise skip.
	addi a0, a0, 1		
skip:	lw t0, 4(t0)		# Load next node to register t0.
	bne zero, t0, loop
	li a7, 1
	ecall
	li a7, 10
	ecall
	
