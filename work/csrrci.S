#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64M
RVTEST_CODE_BEGIN

  li  t0, 0xFF
  csrw mscratch, t0

  csrrci t1, mscratch,0x0F 


  li t2, 0xFF
  bne t1, t2, fail


  csrr t3, mscratch
  li t4, 0xF0
  bne t3, t4, fail

pass:
  RVTEST_PASS

fail:
  RVTEST_FAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
