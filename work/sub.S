#*****************************************************************************
# sub.S
#-----------------------------------------------------------------------------
#
# Test sub instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2,  sub, 0x00000000, 0x00000000, 0x00000000 );
  TEST_RR_OP( 3,  sub, 0x00000000, 0x00000001, 0x00000001 );
  TEST_RR_OP( 4,  sub, 0xfffffffffffffffc, 0x00000003, 0x00000007 );

  TEST_RR_OP( 5,  sub, 0x0000000000008000, 0x0000000000008000, 0x0000000000000000 );
  TEST_RR_OP( 6,  sub, 0xffffffff80000001, 0x0000000000000000, 0x000000007fffffff );
  TEST_RR_OP( 7, sub, 0x00000000ffffff01, 0x00000000ffffff80, 0x000000000000007f );

  TEST_RR_OP( 8,  sub, 0x0000000000007fff, 0x0000000000007fff, 0x0000000000000000 );
  TEST_RR_OP( 9,  sub, 0x000000007fffffff, 0x000000007fffffff, 0x0000000000000000 );
  TEST_RR_OP(10,  sub, 0x000000007fff8000, 0x000000007fffffff, 0x0000000000007fff );

  TEST_RR_OP(11,  sub, 0xffffffff80000001, 0xffffffff80007fff, 0x0000000000007ffe );
  TEST_RR_OP(12,  sub, 0x0000000000000000, 0x000000007fff7fff, 0x000000007fff7fff );

  TEST_RR_OP(13,  sub, 0x0000000000000001, 0xffffffffffffffff, 0xfffffffffffffffe );
  TEST_RR_OP(14,  sub, 0xffffffffffffffff, 0x0000000000000000, 0x0000000000000001 );
  TEST_RR_OP(15,  sub, 0x0000000000000000, 0xffffffffffffffff, 0xffffffffffffffff );

  TEST_RR_OP(16,  sub, 0x0000000000000002, 0x0000000080000001, 0x000000007fffffff );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 17, sub, 2, 13, 11 );
  TEST_RR_SRC2_EQ_DEST( 18, sub, 3, 14, 11 );
  TEST_RR_SRC12_EQ_DEST(19, sub, 0, 13 );

  #-------------------------------------------------------------
  # Bypassing tests
  #-------------------------------------------------------------

  TEST_RR_DEST_BYPASS( 20, 0, sub, 2, 13, 11 );
  TEST_RR_DEST_BYPASS( 21, 1, sub, 3, 14, 11 );
  TEST_RR_DEST_BYPASS( 22, 2, sub, 4, 15, 11 );

  TEST_RR_SRC12_BYPASS( 23, 0, 0, sub, 2, 13, 11 );
  TEST_RR_SRC12_BYPASS( 24, 0, 1, sub, 3, 14, 11 );
  TEST_RR_SRC12_BYPASS( 25, 0, 2, sub, 4, 15, 11 );
  TEST_RR_SRC12_BYPASS( 26, 1, 0, sub, 2, 13, 11 );
  TEST_RR_SRC12_BYPASS( 27, 1, 1, sub, 3, 14, 11 );
  TEST_RR_SRC12_BYPASS( 28, 2, 0, sub, 4, 15, 11 );

  TEST_RR_SRC21_BYPASS( 29, 0, 0, sub, 2, 13, 11 );
  TEST_RR_SRC21_BYPASS( 30, 0, 1, sub, 3, 14, 11 );
  TEST_RR_SRC21_BYPASS( 31, 0, 2, sub, 4, 15, 11 );
  TEST_RR_SRC21_BYPASS( 32, 1, 0, sub, 2, 13, 11 );
  TEST_RR_SRC21_BYPASS( 33, 1, 1, sub, 3, 14, 11 );
  TEST_RR_SRC21_BYPASS( 34, 2, 0, sub, 4, 15, 11 );

  TEST_RR_ZEROSRC1( 35, sub, -15, 15 );
  TEST_RR_ZEROSRC2( 36, sub, 32, 32 );
  TEST_RR_ZEROSRC12(37, sub, 0 );
  TEST_RR_ZERODEST( 38, sub, 16, 30 );

  TEST_PASSFAIL

RVTEST_CODE_END

.data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END
