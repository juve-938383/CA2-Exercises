# Count the length of a linked list.

.data
	list:	.word n01
	n01:	.word  7, n02
	n02:	.word  5, n03
	n03:	.word -2, n04
	n04:	.word  0, n05
	n05:	.word -3, 0

.text
	lui t0, 0x10010
	lw t0, 0(t0)		# Load first node to register t0.
	# We assume list has at least one node.
	# The loop runs for each node.
loop:	addi a0, a0, 1		# Increment count.
	lw t0, 4(t0)		# Load next node.
	bne t0, zero, loop	
	li a7, 1
	ecall
	li a7, 10
	ecall
