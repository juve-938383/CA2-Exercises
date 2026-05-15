# Count the length of a linked list recursively.

.data
	list:	.word n01
	n01:	.word  7, n02
	n02:	.word  5, n03
	n03:	.word -2, n04
	n04:	.word  0, n05
	n05:	.word -3, 0
	
.text
	lui t0, 0x10010
	lw t0, 0(t0)		# Load first node.
	jal ra, count		# Call the function.
	li a7, 1
	ecall
	li a7, 10
	ecall
	
count:
	bne t0, zero, recursiveCase	# If we have reached the end of the node, stay in the base case, otherwise jump to recursiveCase.
	jalr zero, ra, 0		# Base case: return from the function.
recursiveCase:
	addi sp, sp, -4		
	sw ra, 0(sp)		# Store return address to the stack.
	lw t0, 4(t0)		# Move to the next node.
	jal ra, count
	addi a0, a0, 1		# Once we have returned from recursion, increment count for each element.
	lw ra, 0(sp)
	addi sp, sp, 4		# Load return address and give memory back to the stack.
	jalr zero, ra, 0	
