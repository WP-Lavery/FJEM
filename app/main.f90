PROGRAM main
  USE FJEM
  IMPLICIT NONE
  
  INTEGER, PARAMETER :: FJEMP = FJEM_PRECISION
  TYPE(Functor) :: f1, f2

  f1 = Functor(some_function)
  print *, f1%call([Dual(2.0_FJEMP, 3.0_FJEMP), Dual(4.0_FJEMP, 5.0_FJEMP)])

  CONTAINS
    FUNCTION some_function(x) RESULT(y)
      TYPE(Dual), INTENT(IN) :: x(:)
      TYPE(Dual), ALLOCATABLE :: y(:)

      y = [x(1)**x(2)]
    END FUNCTION some_function
END PROGRAM main
