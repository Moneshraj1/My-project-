#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  li a0, 7
  li a1, 0
  li a2, 1

fib_loop:
  add a3, a1, a2
  mv a1, a2
  mv a2, a3
  addi a0, a0, -1   

  li t0, 1
  ble a0, t0, fib_end
  j fib_loop

fib_end:
  li a4, 13
  bne a2, a4, fail

  RVTEST_PASS


fail:
  RVTEST_FAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
