.global _start
_start:

	LDR r2, =my_list 	@ Pointer for reading
	LDR r3, =my_list 	@ Pointer for writing
	MOV r0, #0 			@ Loop Counter
	MOV r1, #3 		    @ Loop limit
	
loop:
	CMP r0, r1
	BGE end
	LDR r4, [r2], #4	
	LSL r4, #1 			@ The second digit acts as n
	STR r4, [r3], #4
	ADD r0, #1
	BAL loop
	
end:
	svc #0
	
.data
	my_list:
		.word 5, 10, 15