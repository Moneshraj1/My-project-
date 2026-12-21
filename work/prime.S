#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  li a0, 17       # Number to check
  li a1, 2         # Divisor
  li a2, 0         # Result flag (0 = prime unless divisible)

check_loop:
  li a3, 0
  rem a3, a0, a1   # a3 = a0 % a1
  beq a3, zero, not_prime

  addi a1, a1, 1
  mul a4, a1, a1
  bge a4, a0, is_prime  # if i*i >= n, stop loop

  j check_loop

not_prime:
  li a2, 1         # Mark as not prime

is_prime:
  li a3, 0
  beq a2, a3, pass
  RVTEST_FAIL

pass:
  RVTEST_PASS

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
