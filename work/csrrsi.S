#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64M
RVTEST_CODE_BEGIN


  li   t0, 0xF0
  csrw mscratch, t0

  csrrsi t1, mscratch, 0x0F

  li    t2, 0xF0
  li    t3, 0xFF

  bne   t1, t2, fail
  csrr  t4, mscratch
  bne   t4, t3, fail
pass:
  RVTEST_PASS

fail:
  RVTEST_FAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
