MODULE FJEM_MATHS_TYPES_FUNCTOR
  USE FJEM_CORE
  USE FJEM_MATHS_TYPES_FUNCTOR_INTERFACES
  IMPLICIT NONE
  PRIVATE
  PUBLIC :: Functor, &
            SCALAR_INTEGER_FUNCTOR_WRAPPER, INTEGER_FUNCTOR_WRAPPER, &
            SCALAR_REAL_FUNCTOR_WRAPPER, REAL_FUNCTOR_WRAPPER, &
            SCALAR_COMPLEX_FUNCTOR_WRAPPER, COMPLEX_FUNCTOR_WRAPPER, &
            SCALAR_DUAL_FUNCTOR_WRAPPER, DUAL_FUNCTOR_WRAPPER

  TYPE, EXTENDS(FJEM_TYPE_WRAPPER) :: Functor
    CLASS(*), ALLOCATABLE :: func
    CONTAINS
      PROCEDURE :: type_id => functor_type_id
      PROCEDURE :: type_name => functor_type_name
  END TYPE Functor

  INTERFACE Functor
    MODULE PROCEDURE set_functor_scalar_integer
    MODULE PROCEDURE set_functor_scalar_real
    MODULE PROCEDURE set_functor_scalar_complex
    MODULE PROCEDURE set_functor_scalar_dual
    MODULE PROCEDURE set_functor_integer
    MODULE PROCEDURE set_functor_real
    MODULE PROCEDURE set_functor_complex
    MODULE PROCEDURE set_functor_dual
  END INTERFACE

  INTERFACE
    MODULE FUNCTION functor_type_id(self) RESULT(id)
      CLASS(Functor), INTENT(IN) :: self
      INTEGER :: id
    END FUNCTION functor_type_id

    MODULE FUNCTION functor_type_name(self) RESULT(name)
      CLASS(Functor), INTENT(IN) :: self
      CHARACTER(LEN=:), ALLOCATABLE :: name
    END FUNCTION functor_type_name
    
    !-- Scalar Functor Constructors --!
    MODULE FUNCTION set_functor_scalar_integer(input_integer_function) RESULT(integer_functor)
      PROCEDURE(SCALAR_INTEGER_FUNCTION) :: input_integer_function
      TYPE(Functor) :: integer_functor
    END FUNCTION set_functor_scalar_integer
    
    MODULE FUNCTION set_functor_scalar_real(input_real_function) RESULT(real_functor)
      PROCEDURE(SCALAR_REAL_FUNCTION) :: input_real_function
      TYPE(Functor) :: real_functor
    END FUNCTION set_functor_scalar_real
    
    MODULE FUNCTION set_functor_scalar_complex(input_complex_function) RESULT(complex_functor)
      PROCEDURE(SCALAR_COMPLEX_FUNCTION) :: input_complex_function
      TYPE(Functor) :: complex_functor
    END FUNCTION set_functor_scalar_complex
    
    MODULE FUNCTION set_functor_scalar_dual(input_dual_function) RESULT(dual_functor)
      PROCEDURE(SCALAR_DUAL_FUNCTION) :: input_dual_function
      TYPE(Functor) :: dual_functor
    END FUNCTION set_functor_scalar_dual

    !-- Vector Functor Constructors --!
    MODULE FUNCTION set_functor_integer(input_integer_function) RESULT(integer_functor)
      PROCEDURE(INTEGER_FUNCTION) :: input_integer_function
      TYPE(Functor) :: integer_functor
    END FUNCTION set_functor_integer
    
    MODULE FUNCTION set_functor_real(input_real_function) RESULT(real_functor)
      PROCEDURE(REAL_FUNCTION) :: input_real_function
      TYPE(Functor) :: real_functor
    END FUNCTION set_functor_real
    
    MODULE FUNCTION set_functor_complex(input_complex_function) RESULT(complex_functor)
      PROCEDURE(COMPLEX_FUNCTION) :: input_complex_function
      TYPE(Functor) :: complex_functor
    END FUNCTION set_functor_complex
    
    MODULE FUNCTION set_functor_dual(input_dual_function) RESULT(dual_functor)
      PROCEDURE(DUAL_FUNCTION) :: input_dual_function
      TYPE(Functor) :: dual_functor
    END FUNCTION set_functor_dual
  END INTERFACE
END MODULE FJEM_MATHS_TYPES_FUNCTOR
