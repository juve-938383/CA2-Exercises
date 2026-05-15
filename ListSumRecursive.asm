# Sum the elements of a linked list recursively.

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
	jal ra, sum		# Call the function.
	li a7, 1
	ecall
	li a7, 10
	ecall
	
sum:	bne t0, zero, recursiveCase	# If we have reached the end of the node, stay in the base case, otherwise jump to recursiveCase.
	jalr zero, ra, 0		# Base case: return from the function.
recursiveCase:
	lw t1, 0(t0)		# Load element in register t1.
	addi sp, sp, -4
	sw ra, 0(sp)
	addi sp, sp, -4
	sw t1, 0(sp)		# Store return address and current element to the stack.
	lw t0, 4(t0)		# Load next node to register t0.
	jal ra, sum
	lw t1, 0(sp)		
	addi sp, sp, 4
	add a0, a0, t1		# Load back the element stored in the stack and add it to the sum.
	lw ra, 0(sp)		# Load return address and exit the function.
	addi sp, sp, 4		# Don't forget to always give memory back to the stack!
	jalr zero, ra, 0
	
