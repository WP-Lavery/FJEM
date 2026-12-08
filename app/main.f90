PROGRAM main
  USE FJEM
  IMPLICIT NONE
  
  INTEGER, PARAMETER :: FJEMP = FJEM_PRECISION
  TYPE(Functor) :: f1

  f1 = Functor(some_function)
  print *, f1%call(Dual([pi_, e_]))

  CONTAINS
    FUNCTION some_function(x) RESULT(y)
      TYPE(Dual), INTENT(IN) :: x
      TYPE(Dual) :: y

      y = x*2
    END FUNCTION some_function
END PROGRAM main
