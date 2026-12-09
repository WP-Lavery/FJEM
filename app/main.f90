PROGRAM main
  USE FJEM
  IMPLICIT NONE
  
  INTEGER, PARAMETER :: FJEMP = FJEM_PRECISION
  TYPE(Functor) :: f1

  f1 = Functor(some_function)
  print *, Dual(1.0_FJEMP, 2.0_FJEMP)
  print *, Dual(CMPLX(1.0_FJEMP, 2.0_FJEMP, KIND=FJEMP), 3.0_FJEMP)
  print *, Dual(1.0_FJEMP, CMPLX(2.0_FJEMP, 3.0_FJEMP, KIND=FJEMP))
  print *, Dual(CMPLX(1.0_FJEMP, 2.0_FJEMP, KIND=FJEMP), CMPLX(3.0_FJEMP, 4.0_FJEMP, KIND=FJEMP))


  CONTAINS
    FUNCTION some_function(x) RESULT(y)
      TYPE(Dual), INTENT(IN) :: x(:)
      TYPE(Dual), ALLOCATABLE :: y(:)

      y = [x(1)**x(2)]
    END FUNCTION some_function
END PROGRAM main
