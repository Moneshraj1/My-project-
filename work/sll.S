#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Basic shift tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2,  sll, 0x00000000, 0x00000000, 0 );
  TEST_RR_OP( 3,  sll, 0x00000008, 0x00000001, 3 );
  TEST_PASSFAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN
  TEST_DATA
RVTEST_DATA_END
