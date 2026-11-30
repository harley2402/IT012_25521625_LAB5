.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100

.text
.globl main
main:
  la   $a0, usage_arr         # $a0 = dia chi phan tu dau cua mang
  li   $a1, 12                # $a1 = so phan tu (n = 12)
  jal  sum_rec

  add  $a0, $v0, $zero        # Chuyen ket qua tong (1995) vao $a0 de in
  li   $v0, 1
  syscall

  li   $v0, 10                # Ket thuc chuong trinh
  syscall

# sum_rec: $a0 = dia chi phan tu dau, $a1 = so phan tu n
#          tra ve $v0 = tong n phan tu
sum_rec:
  beq  $a1, $zero, BaseCase   # Truong hop co so: neu n == 0 thi tra ve 0

  addi $sp, $sp, -8           # Cap phat khung ngan xep 8 byte
  sw   $ra, 0($sp)            # Cat dia chi tro ve $ra
  lw   $t0, 0($a0)            # Lay gia tri phan tu dau hien tai arr[0]
  sw   $t0, 4($sp)            # Cat arr[0] len ngan xep de giu qua lenh jal

  addi $a0, $a0, 4            # Dich con tro sang phan tu ke tiep (arr + 4)
  addi $a1, $a1, -1           # Giam so phan tu con lai (n - 1)
  jal  sum_rec                # Goi de quy tinh tong (n - 1) phan tu

  lw   $t0, 4($sp)            # Lay lai gia tri arr[0] da cat
  lw   $ra, 0($sp)            # Khoi phuc dia chi tro ve $ra
  addi $sp, $sp, 8            # Giai phong khung ngan xep 8 byte

  add  $v0, $t0, $v0          # $v0 = arr[0] + sum_rec(arr + 4, n - 1)
  jr   $ra

BaseCase:
  add  $v0, $zero, $zero      # Tong cua 0 phan tu bang 0
  jr   $ra