.global _start
_start:

    MOV r0, #42         @ Data for first register
    MOV r1, #100        @ Data for second register

    @ Call for scramble function
    BL scramble

        
end:
	SVC #0

scramble:
    @ Protect r0 and r1 by pushing them to the stack
	PUSH {r0, r1}
    
    @ Random method expressions
    MOV r0, #99
    MOV r1, #99
    ADD r2, r0, r1
    
    @ Retrieve original values back from the stack
	POP {r0, r1}

    @ Return to the main code using the link register
	BX lr
    