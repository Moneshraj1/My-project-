#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

test:
   li a0, -5
   li a1, 10
   bge a1,a0,test1
test1:
   bgeu a0,a1,pass
   RVTEST_FAIL
pass:
   RVTEST_PASS

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
    TEST_DATA
RVTEST_DATA_END
