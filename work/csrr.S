#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64M
RVTEST_CODE_BEGIN

li t0, 0xCD
csrw mscratch, t0      # Fully writable CSR
csrr t1, mscratch
li t2, 0xCD
bne t1, t2, fail

RVTEST_PASS
fail:
  RVTEST_FAIL


RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
