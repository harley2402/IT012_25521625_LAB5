# Ho va ten : Nguyen Tien Tai.
# MSSV: 25521625
# Ma nguon MR - De quy
.data
arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100

.text
.globl main
main:
  la   $a0, arr
  li   $a1, 12
  jal  sum_rec

  add  $a0, $v0, $zero
  li   $v0, 1
  syscall

  li   $v0, 10
  syscall

sum_rec:
  beq  $a1, $zero, BaseCase

  addi $sp, $sp, -8
  sw   $ra, 0($sp)
  lw   $t0, 0($a0)
  sw   $t0, 4($sp)

  addi $a0, $a0, 4
  addi $a1, $a1, -1
  jal  sum_rec

  lw   $t0, 4($sp)
  lw   $ra, 0($sp)
  addi $sp, $sp, 8

  add  $v0, $t0, $v0
  jr   $ra

BaseCase:
  add  $v0, $zero, $zero
  jr   $ra
