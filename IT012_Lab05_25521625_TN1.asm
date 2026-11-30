# Ho va ten: Nguyen Tien Tai
# MSSSV: 25521625
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall

  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero  # chuyen dien nang vua nhap vao $a0
  jal  tier

  # >>> in "Bac: " roi in ket qua cua tier
  add  $t0, $v0, $zero  
  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero  
  syscall

  li   $v0, 10
  syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t1, $a0, 101    
  bne  $t1, $zero, Bac1
  slti $t1, $a0, 151    
  bne  $t1, $zero, Bac2
  slti $t1, $a0, 201    
  bne  $t1, $zero, Bac3
  j    Bac4
Bac1:
  addi $v0, $zero, 1
  j    End
Bac2:
  addi $v0, $zero, 2
  j    End
Bac3:
  addi $v0, $zero, 3
  j    End
Bac4:
  addi $v0, $zero, 4
End:
  jr   $ra
