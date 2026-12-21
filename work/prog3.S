
#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

    li x5, 7              # Load 7 into x5
    li x6, 8              # Load 8 into x6
    add x8, x5, x6        # x8 = x5 + x6 = 15

    li x7, 16     # Expected result
branch_test:
    # Compare x8 with expected result
    bne x8, x7, fail_case

    RVTEST_PASS           # Test passed

fail_case:
    mv x8,x7
	j  branch_test
    RVTEST_FAIL     # Test failed

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
    TEST_DATA
RVTEST_DATA_END
