
#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  # 10 / 5 = 2
  TEST_RR_OP( 2, div, 2, 10, 5 )

  # 10 / -5 = -2
  TEST_RR_OP( 4, div, -2, 10, -5 )

  # -10 / -5 = 2
  TEST_RR_OP( 5, div, 2, -10, -5 )

  # 0 / 5 = 0
  TEST_RR_OP( 6, div, 0, 0, 5 )

  # Division by zero (result should be -1 as per RISC-V spec)
  TEST_RR_OP( 7, div, -1, 10, 0 )

  # Source/Destination overlap test
  TEST_RR_SRC1_EQ_DEST( 9, div, 2, 10, 5 )
  TEST_RR_SRC2_EQ_DEST(10, div, 2, 10, 5 )
  TEST_RR_SRC12_EQ_DEST(11, div, 1, 5 )

  # Zero register test: destination x0, result discarded
  TEST_RR_ZERODEST(12, div, 10, 5 )

  TEST_PASSFAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
