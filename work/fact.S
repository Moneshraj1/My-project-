#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  li a0, 5
  li a1, 1
factorial_loop:
  mul a1, a1, a0
  addi a0, a0, -1
  bnez a0, factorial_loop

  li a2, 120
  bne a1, a2, fail 
  RVTEST_PASS

fail:
  RVTEST_FAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
