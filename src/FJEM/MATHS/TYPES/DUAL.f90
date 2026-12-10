MODULE FJEM_MATHS_TYPES_DUAL
  USE FJEM_CORE
  IMPLICIT NONE

  TYPE, EXTENDS(FJEM_TYPE_WRAPPER) :: Dual
    COMPLEX(KIND=FJEM_PRECISION) :: primal
    COMPLEX(KIND=FJEM_PRECISION) :: tangent
    CONTAINS
      PROCEDURE :: type_id => dual_id
      PROCEDURE :: type_name => dual_name
      PROCEDURE, PRIVATE :: write_dual
      GENERIC :: write(formatted) => write_dual
  END TYPE

  INTERFACE Dual
    MODULE PROCEDURE set_dual
  END INTERFACE

  INTERFACE PRIMAL
    MODULE PROCEDURE get_dual_primal
  END INTERFACE

  INTERFACE TANGENT
    MODULE PROCEDURE get_dual_tangent
  END INTERFACE

  INTERFACE REAL
    MODULE PROCEDURE get_dual_real
  END INTERFACE

  INTERFACE NILPOTENT
    MODULE PROCEDURE get_dual_nilpotent
  END INTERFACE

  INTERFACE AIMAG
    MODULE PROCEDURE get_dual_imaginary
  END INTERFACE

  INTERFACE NILIMAG
    MODULE PROCEDURE get_dual_nilimag
  END INTERFACE

  INTERFACE OPERATOR(+)
    MODULE PROCEDURE dual_plus_dual
    MODULE PROCEDURE dual_plus_integer
    MODULE PROCEDURE integer_plus_dual
    MODULE PROCEDURE dual_plus_real
    MODULE PROCEDURE real_plus_dual
    MODULE PROCEDURE unary_dual_plus
  END INTERFACE

  INTERFACE OPERATOR(-)
    MODULE PROCEDURE dual_minus_dual
    MODULE PROCEDURE dual_minus_integer
    MODULE PROCEDURE integer_minus_dual
    MODULE PROCEDURE dual_minus_real
    MODULE PROCEDURE real_minus_dual
    MODULE PROCEDURE unary_dual_minus
  END INTERFACE

  INTERFACE OPERATOR(*)
    MODULE PROCEDURE dual_multiply_dual
    MODULE PROCEDURE dual_multiply_integer
    MODULE PROCEDURE integer_multiply_dual
    MODULE PROCEDURE dual_multiply_real
    MODULE PROCEDURE real_multiply_dual
  END INTERFACE
  
  INTERFACE OPERATOR(/)
    MODULE PROCEDURE dual_divide_dual
    MODULE PROCEDURE dual_divide_integer
    MODULE PROCEDURE integer_divide_dual
    MODULE PROCEDURE dual_divide_real
    MODULE PROCEDURE real_divide_dual
  END INTERFACE

  INTERFACE OPERATOR(**)
    MODULE PROCEDURE dual_power_dual
    MODULE PROCEDURE dual_power_integer
    MODULE PROCEDURE integer_power_dual
    MODULE PROCEDURE dual_power_real
    MODULE PROCEDURE real_power_dual
  END INTERFACE

  INTERFACE OPERATOR(==)
    MODULE PROCEDURE dual_compare_dual
    MODULE PROCEDURE dual_compare_integer
    MODULE PROCEDURE integer_compare_dual
    MODULE PROCEDURE dual_compare_real
    MODULE PROCEDURE real_compare_dual
    MODULE PROCEDURE dual_compare_complex
    MODULE PROCEDURE complex_compare_dual
  END INTERFACE

  INTERFACE
    module function set_dual(dual_primal, dual_tangent) result(dual_out)
      CLASS(*), intent(in) :: dual_primal
      CLASS(*), intent(in) :: dual_tangent
      TYPE(dual) :: dual_out
    end function set_dual
    
    MODULE FUNCTION get_dual_primal(dual_in) RESULT(primal_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      COMPLEX(KIND=FJEM_PRECISION) :: primal_out
    END FUNCTION get_dual_primal

    MODULE FUNCTION get_dual_tangent(dual_in) RESULT(tangent_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      COMPLEX(KIND=FJEM_PRECISION) :: tangent_out
    END FUNCTION get_dual_tangent
    
    MODULE FUNCTION get_dual_real(dual_in) RESULT(real_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION) :: real_out
    END FUNCTION get_dual_real
    
    MODULE FUNCTION get_dual_nilpotent(dual_in) RESULT(nilpotent_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION) :: nilpotent_out
    END FUNCTION get_dual_nilpotent
    
    MODULE FUNCTION get_dual_imaginary(dual_in) RESULT(imaginary_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION) :: imaginary_out
    END FUNCTION get_dual_imaginary
    
    MODULE FUNCTION get_dual_nilimag(dual_in) RESULT(nilimag_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION) :: nilimag_out
    END FUNCTION get_dual_nilimag
    
    MODULE FUNCTION dual_id(self) RESULT(id)
      CLASS(Dual), INTENT(IN) :: self
      INTEGER :: id
    END FUNCTION dual_id
    
    MODULE FUNCTION dual_name(self) RESULT(name)
      CLASS(Dual), INTENT(IN) :: self
      CHARACTER(LEN=:), ALLOCATABLE :: name
    END FUNCTION dual_name

    MODULE SUBROUTINE write_dual(dtv, unit, iotype, v_list, iostat, iomsg)
      CLASS(Dual), INTENT(IN) :: dtv
      INTEGER, INTENT(IN) :: unit
      CHARACTER(LEN=*), INTENT(IN) :: iotype
      INTEGER, INTENT(IN) :: v_list(:)
      INTEGER, INTENT(OUT) :: iostat      
      CHARACTER(LEN=*), INTENT(INOUT) :: iomsg
    END SUBROUTINE write_dual

    !-- Mathematics Operator(+) Overloading --!
    MODULE FUNCTION dual_plus_dual(dual1, dual2) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual1
      TYPE(Dual), INTENT(IN) :: dual2
      TYPE(Dual) :: dual_out
    END FUNCTION dual_plus_dual

    MODULE FUNCTION dual_plus_integer(dual_in, int_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_plus_integer
    
    MODULE FUNCTION integer_plus_dual(int_in, dual_in) RESULT(dual_out)
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION integer_plus_dual

    MODULE FUNCTION dual_plus_real(dual_in, real_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_plus_real
    
    MODULE FUNCTION real_plus_dual(real_in, dual_in) RESULT(dual_out)
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION real_plus_dual

    MODULE FUNCTION unary_dual_plus(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION unary_dual_plus
    
    !-- Mathematics Operator(-) Overloading --!
    MODULE FUNCTION dual_minus_dual(dual1, dual2) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual1
      TYPE(Dual), INTENT(IN) :: dual2
      TYPE(Dual) :: dual_out
    END FUNCTION dual_minus_dual

    MODULE FUNCTION dual_minus_integer(dual_in, int_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_minus_integer
    
    MODULE FUNCTION integer_minus_dual(int_in, dual_in) RESULT(dual_out)
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION integer_minus_dual

    MODULE FUNCTION dual_minus_real(dual_in, real_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_minus_real
    
    MODULE FUNCTION real_minus_dual(real_in, dual_in) RESULT(dual_out)
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION real_minus_dual

    MODULE FUNCTION unary_dual_minus(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION unary_dual_minus
    
    !-- Mathematics Operator(*) Overloading --!
    MODULE FUNCTION dual_multiply_dual(dual1, dual2) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual1
      TYPE(Dual), INTENT(IN) :: dual2
      TYPE(Dual) :: dual_out
    END FUNCTION dual_multiply_dual

    MODULE FUNCTION dual_multiply_integer(dual_in, int_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_multiply_integer
    
    MODULE FUNCTION integer_multiply_dual(int_in, dual_in) RESULT(dual_out)
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION integer_multiply_dual

    MODULE FUNCTION dual_multiply_real(dual_in, real_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_multiply_real
    
    MODULE FUNCTION real_multiply_dual(real_in, dual_in) RESULT(dual_out)
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION real_multiply_dual
    
    !-- Mathematics Operator(/) Overloading --!
    MODULE FUNCTION dual_divide_dual(dual1, dual2) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual1
      TYPE(Dual), INTENT(IN) :: dual2
      TYPE(Dual) :: dual_out
    END FUNCTION dual_divide_dual

    MODULE FUNCTION dual_divide_integer(dual_in, int_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_divide_integer
    
    MODULE FUNCTION integer_divide_dual(int_in, dual_in) RESULT(dual_out)
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION integer_divide_dual

    MODULE FUNCTION dual_divide_real(dual_in, real_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_divide_real
    
    MODULE FUNCTION real_divide_dual(real_in, dual_in) RESULT(dual_out)
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION real_divide_dual
    
    !-- Mathematics Operator(**) Overloading --!
    MODULE FUNCTION dual_power_dual(dual1, dual2) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual1
      TYPE(Dual), INTENT(IN) :: dual2
      TYPE(Dual) :: dual_out
    END FUNCTION dual_power_dual

    MODULE FUNCTION dual_power_integer(dual_in, int_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_power_integer
    
    MODULE FUNCTION integer_power_dual(int_in, dual_in) RESULT(dual_out)
      INTEGER, INTENT(IN) :: int_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION integer_power_dual

    MODULE FUNCTION dual_power_real(dual_in, real_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_power_real
    
    MODULE FUNCTION real_power_dual(real_in, dual_in) RESULT(dual_out)
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION real_power_dual

    !-- Comparison Operator(==) Overloading --!
    MODULE FUNCTION dual_compare_dual(dual1, dual2) RESULT(logical_out)
      TYPE(Dual), INTENT(IN) :: dual1
      TYPE(Dual), INTENT(IN) :: dual2
      LOGICAL :: logical_out
    END FUNCTION dual_compare_dual
    
    MODULE FUNCTION dual_compare_integer(dual_in, integer_in) RESULT(logical_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      INTEGER, INTENT(IN) :: integer_in
      LOGICAL :: logical_out
    END FUNCTION dual_compare_integer
    
    MODULE FUNCTION integer_compare_dual(integer_in, dual_in) RESULT(logical_out)
      INTEGER, INTENT(IN) :: integer_in
      TYPE(Dual), INTENT(IN) :: dual_in
      LOGICAL :: logical_out
    END FUNCTION integer_compare_dual
    
    MODULE FUNCTION dual_compare_real(dual_in, real_in) RESULT(logical_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      LOGICAL :: logical_out
    END FUNCTION dual_compare_real
    
    MODULE FUNCTION real_compare_dual(real_in, dual_in) RESULT(logical_out)
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: real_in
      TYPE(Dual), INTENT(IN) :: dual_in
      LOGICAL :: logical_out
    END FUNCTION real_compare_dual
    
    MODULE FUNCTION dual_compare_complex(dual_in, complex_in) RESULT(logical_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      COMPLEX(KIND=FJEM_PRECISION), INTENT(IN) :: complex_in
      LOGICAL :: logical_out
    END FUNCTION dual_compare_complex
    
    MODULE FUNCTION complex_compare_dual(complex_in, dual_in) RESULT(logical_out)
      COMPLEX(KIND=FJEM_PRECISION), INTENT(IN) :: complex_in
      TYPE(Dual), INTENT(IN) :: dual_in
      LOGICAL :: logical_out
    END FUNCTION complex_compare_dual
  END INTERFACE
END MODULE FJEM_MATHS_TYPES_DUAL
