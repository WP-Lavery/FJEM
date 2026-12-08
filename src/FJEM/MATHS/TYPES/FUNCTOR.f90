MODULE FJEM_MATHS_TYPES_FUNCTOR
  USE FJEM_CORE
  USE FJEM_MATHS_TYPES_FUNCTOR_INTERFACES
  IMPLICIT NONE
  PRIVATE
  PUBLIC :: Functor, &
            SCALAR_INTEGER_FUNCTOR_WRAPPER, VECTOR_INTEGER_FUNCTOR_WRAPPER, &
            SCALAR_REAL_FUNCTOR_WRAPPER, VECTOR_REAL_FUNCTOR_WRAPPER, &
            SCALAR_COMPLEX_FUNCTOR_WRAPPER, VECTOR_COMPLEX_FUNCTOR_WRAPPER, &
            SCALAR_DUAL_FUNCTOR_WRAPPER, VECTOR_DUAL_FUNCTOR_WRAPPER

  TYPE, EXTENDS(FJEM_TYPE_WRAPPER) :: Functor
    CLASS(*), ALLOCATABLE :: func
    CONTAINS
      PROCEDURE :: type_id => functor_type_id
      PROCEDURE :: type_name => functor_type_name
      PROCEDURE, PRIVATE :: call_functor_scalar_integer
      PROCEDURE, PRIVATE :: call_functor_scalar_real
      PROCEDURE, PRIVATE :: call_functor_scalar_complex
      PROCEDURE, PRIVATE :: call_functor_scalar_dual
      PROCEDURE, PRIVATE :: call_functor_vector_integer
      PROCEDURE, PRIVATE :: call_functor_vector_real
      PROCEDURE, PRIVATE :: call_functor_vector_complex
      PROCEDURE, PRIVATE :: call_functor_vector_dual
      GENERIC :: call => call_functor_scalar_integer, &
                         call_functor_scalar_real, &
                         call_functor_scalar_complex, &
                         call_functor_scalar_dual, &
                         call_functor_vector_integer, &
                         call_functor_vector_real, &
                         call_functor_vector_complex, &
                         call_functor_vector_dual
  END TYPE Functor

  INTERFACE Functor
    MODULE PROCEDURE set_functor_scalar_integer
    MODULE PROCEDURE set_functor_scalar_real
    MODULE PROCEDURE set_functor_scalar_complex
    MODULE PROCEDURE set_functor_scalar_dual
    MODULE PROCEDURE set_functor_vector_integer
    MODULE PROCEDURE set_functor_vector_real
    MODULE PROCEDURE set_functor_vector_complex
    MODULE PROCEDURE set_functor_vector_dual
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
    MODULE FUNCTION set_functor_vector_integer(input_integer_function) RESULT(integer_functor)
      PROCEDURE(VECTOR_INTEGER_FUNCTION) :: input_integer_function
      TYPE(Functor) :: integer_functor
    END FUNCTION set_functor_vector_integer
    
    MODULE FUNCTION set_functor_vector_real(input_real_function) RESULT(real_functor)
      PROCEDURE(VECTOR_REAL_FUNCTION) :: input_real_function
      TYPE(Functor) :: real_functor
    END FUNCTION set_functor_vector_real
    
    MODULE FUNCTION set_functor_vector_complex(input_complex_function) RESULT(complex_functor)
      PROCEDURE(VECTOR_COMPLEX_FUNCTION) :: input_complex_function
      TYPE(Functor) :: complex_functor
    END FUNCTION set_functor_vector_complex
    
    MODULE FUNCTION set_functor_vector_dual(input_dual_function) RESULT(dual_functor)
      PROCEDURE(VECTOR_DUAL_FUNCTION) :: input_dual_function
      TYPE(Functor) :: dual_functor
    END FUNCTION set_functor_vector_dual

    !-- Scalar Functor Calling --!
    MODULE FUNCTION call_functor_scalar_integer(self, input_integer_value) RESULT(output_integer_value)
      CLASS(Functor), INTENT(INOUT) :: self
      INTEGER, INTENT(IN) :: input_integer_value
      INTEGER :: output_integer_value
    END FUNCTION call_functor_scalar_integer
    
    MODULE FUNCTION call_functor_scalar_real(self, input_real_value) RESULT(output_real_value)
      CLASS(Functor), INTENT(INOUT) :: self
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: input_real_value
      REAL(KIND=FJEM_PRECISION) :: output_real_value
    END FUNCTION call_functor_scalar_real
    
    MODULE FUNCTION call_functor_scalar_complex(self, input_complex_value) RESULT(output_complex_value)
      CLASS(Functor), INTENT(INOUT) :: self
      COMPLEX(KIND=FJEM_PRECISION), INTENT(IN) :: input_complex_value
      COMPLEX(KIND=FJEM_PRECISION) :: output_complex_value
    END FUNCTION call_functor_scalar_complex
    
    MODULE FUNCTION call_functor_scalar_dual(self, input_dual_value) RESULT(output_dual_value)
      CLASS(Functor), INTENT(INOUT) :: self
      TYPE(Dual), INTENT(IN) :: input_dual_value
      TYPE(Dual) :: output_dual_value
    END FUNCTION call_functor_scalar_dual

    !-- Vector Functor Calling --!
    MODULE FUNCTION call_functor_vector_integer(self, input_integer_value) RESULT(output_integer_value)
      CLASS(Functor), INTENT(INOUT) :: self
      INTEGER, INTENT(IN) :: input_integer_value(:)
      INTEGER, ALLOCATABLE :: output_integer_value(:)
    END FUNCTION call_functor_vector_integer
    
    MODULE FUNCTION call_functor_vector_real(self, input_real_value) RESULT(output_real_value)
      CLASS(Functor), INTENT(INOUT) :: self
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: input_real_value(:)
      REAL(KIND=FJEM_PRECISION), ALLOCATABLE :: output_real_value(:)
    END FUNCTION call_functor_vector_real
    
    MODULE FUNCTION call_functor_vector_complex(self, input_complex_value) RESULT(output_complex_value)
      CLASS(Functor), INTENT(INOUT) :: self
      COMPLEX(KIND=FJEM_PRECISION), INTENT(IN) :: input_complex_value(:)
      COMPLEX(KIND=FJEM_PRECISION), ALLOCATABLE :: output_complex_value(:)
    END FUNCTION call_functor_vector_complex
    
    MODULE FUNCTION call_functor_vector_dual(self, input_dual_value) RESULT(output_dual_value)
      CLASS(Functor), INTENT(INOUT) :: self
      TYPE(Dual), INTENT(IN) :: input_dual_value(:)
      TYPE(Dual), ALLOCATABLE :: output_dual_value(:)
    END FUNCTION call_functor_vector_dual
  END INTERFACE
END MODULE FJEM_MATHS_TYPES_FUNCTOR
