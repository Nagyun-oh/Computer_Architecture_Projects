    .text
    .globl main

main:
      addi $2, $0, 0x2000
      addi $3, $0, 16    
      # MEM -> EX Forwarding
      add  $4, $0, $3    
      nop
      nop
      nop  # WB -> ID  : 3stall
L1:
      srl  $4, $4, 1     
      nop
      nop
      nop  # WB -> ID  : 3stall
      blez $4, done      
      nop  # Control dependency -> 1stall
      add  $5, $4, $0   
      nop
      nop
      nop
L2:
      slt  $1, $5, $3    
      nop
      nop
      nop    # WB -> ID  : 3stall
      beq  $1, $0, L1    
      nop  # Control dependency -> 1stall
      sll  $6, $5, 2     
      nop
      nop   # WB -> ID  : 2stall
      add  $6, $6, $2    
      # forward   @@@@@@@@@@@@@@@@2
      lw   $7, 0($6)     
      add  $8, $5, $0    
      nop
      nop
      nop
L3:
      sub  $9, $8, $4    
      nop
      nop
      nop    # WB -> ID  : 3stall
      bltz $9, L4        
      nop
      sll  $10, $9, 2    
      nop
      nop 
      nop    # WB -> ID  : 3stall
      add  $10, $2, $10  
       # forward   @@@@@@@@@@@@@@@@2
      lw   $11, 0($10)   
       # forward   @@@@@@@@@@@@@@@@2
      slt  $1, $7, $11   
      nop
      nop
      nop    # WB -> ID  : 3stall
      beq  $1, $0, L4    
      nop    # Control dependency -> 1stall
      sw   $11, 0($6)    
      add  $6, $10, $0   
      add  $8, $9, $0    
      j    L3    
L4:
      sw   $7, 0($6)     
      addi $5, $5, 1     
      nop       #   WB -> ID  : 3stall   L4 -> L2 : $5 register 
      nop
      j    L2    
      nop
done:
      break              

    .data
LC0:
       .word   31028
       .word   16610
       .word   12937
       .word   7525
       .word   25005
       .word   17956
       .word   23964
       .word   13951
       .word   3084
       .word   23696
        .word   3881
       .word   11872
       .word   24903
       .word   16843
       .word   25957
       .word   25086
