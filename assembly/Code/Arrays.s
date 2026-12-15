.global _start
_start:
    LDR r0, =my_list    @ r0 is now pointing to the start of the array

    LDR r1, [r0], #4    @ Loads 10 into r1, then moves the pointer forward by 4
    LDR r2, [r0], #4    @ Loads 20 into r2, then moves the pointer forward by 4
    LDR r3, [r0], #4    @ Loads 30 into r3, then moves the pointer forward by 4

end:
    SVC #0

.data
my_list:
    .word 10, 20, 30    @ This is your actual array in memory