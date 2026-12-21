#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Basic shift tests
  #-------------------------------------------------------------
  TEST_RR_OP( 2, sra, 0xfffffffffffffffe, 0xfffffffffffffffc, 1 );
  TEST_RR_OP( 3, srl, 0x00000002, 0x00000010, 3 );

  TEST_PASSFAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
