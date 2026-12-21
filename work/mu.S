#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  # 2 * 3 = 6
  TEST_RR_OP( 2, mul, 6, 2, 3 )

  # -2 * 3 = -6
  TEST_RR_OP( 3, mul, -6, -2, 3 )

  # -2 * -3 = 6
  TEST_RR_OP( 5, mul, 6, -2, -3 )

  # 0 * 5 = 0
  TEST_RR_OP( 6, mul, 0, 0, 5 )

  # Source/Destination overlap test
  TEST_RR_SRC1_EQ_DEST( 9, mul, 6, 2, 3 )
  TEST_RR_SRC2_EQ_DEST(10, mul, 6, 2, 3 )
  TEST_RR_SRC12_EQ_DEST(11, mul, 1, 1 )

  # Zero register test: destination x0, result discarded
  TEST_RR_ZERODEST(12, mul, 2, 3 )

  TEST_PASSFAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
