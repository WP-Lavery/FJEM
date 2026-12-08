PROGRAM main
  USE FJEM
  IMPLICIT NONE
  
  INTEGER, PARAMETER :: FJEMP = FJEM_PRECISION
<<<<<<< Updated upstream
  TYPE(shell_argument_reader) :: args
  TYPE(KeyValuePair) :: kvp_test

  call args%init()
  print *, args
  kvp_test = KeyValuePair("Test Key", -2.3_FJEMP)
  print *, kvp_test
  print *, typeName(kvp_test)
  print *, typeof(kvp_test)
  print *, typeName(String("Test"))
  print *, typeof(String("Test"))
=======
  TYPE(Dual) :: d1

  d1 = Dual([2.0_FJEMP, 3.0_FJEMP])
  print *, REAL(d1)
  print *, NILPOTENT(d1)
  print *, d1
>>>>>>> Stashed changes
END PROGRAM main
