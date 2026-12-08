SUBMODULE (FJEM_MATHS_TYPES_FUNCTOR) FJEM_MATHS_TYPES_FUNCTOR_LOGIC
  IMPLICIT NONE
  CONTAINS
    MODULE PROCEDURE functor_type_id 
      id = 335      
    END PROCEDURE functor_type_id
    
    MODULE PROCEDURE functor_type_name 
      name = "Functor"
    END PROCEDURE functor_type_name

    !-- Scalar Functor Construction Logic --!    
    MODULE PROCEDURE set_functor_scalar_integer
      ALLOCATE(integer_functor%func, SOURCE=SCALAR_INTEGER_FUNCTOR_WRAPPER(input_integer_function))
    END PROCEDURE set_functor_scalar_integer
    
    MODULE PROCEDURE set_functor_scalar_real
      ALLOCATE(real_functor%func, SOURCE=SCALAR_REAL_FUNCTOR_WRAPPER(input_real_function))
    END PROCEDURE set_functor_scalar_real
    
    MODULE PROCEDURE set_functor_scalar_complex
      ALLOCATE(complex_functor%func, SOURCE=SCALAR_COMPLEX_FUNCTOR_WRAPPER(input_complex_function))
    END PROCEDURE set_functor_scalar_complex
    
    MODULE PROCEDURE set_functor_scalar_dual
      ALLOCATE(dual_functor%func, SOURCE=SCALAR_DUAL_FUNCTOR_WRAPPER(input_dual_function))
    END PROCEDURE set_functor_scalar_dual

    !-- Vector Functor Construction Logic --!
    MODULE FUNCTION set_functor_vector_integer(input_integer_function) RESULT(integer_functor)
      PROCEDURE(VECTOR_INTEGER_FUNCTION) :: input_integer_function
      TYPE(Functor) :: integer_functor
      ALLOCATE(integer_functor%func, SOURCE=VECTOR_INTEGER_FUNCTOR_WRAPPER(input_integer_function))
    END FUNCTION set_functor_vector_integer
    
    MODULE FUNCTION set_functor_vector_real(input_real_function) RESULT(real_functor)
      PROCEDURE(VECTOR_REAL_FUNCTION) :: input_real_function
      TYPE(Functor) :: real_functor
      ALLOCATE(real_functor%func, SOURCE=VECTOR_REAL_FUNCTOR_WRAPPER(input_real_function))
    END FUNCTION set_functor_vector_real
    
    MODULE FUNCTION set_functor_vector_complex(input_complex_function) RESULT(complex_functor)
      PROCEDURE(VECTOR_COMPLEX_FUNCTION) :: input_complex_function
      TYPE(Functor) :: complex_functor
      ALLOCATE(complex_functor%func, SOURCE=VECTOR_COMPLEX_FUNCTOR_WRAPPER(input_complex_function))
    END FUNCTION set_functor_vector_complex
    
    MODULE FUNCTION set_functor_vector_dual(input_dual_function) RESULT(dual_functor)
      PROCEDURE(VECTOR_DUAL_FUNCTION) :: input_dual_function
      TYPE(Functor) :: dual_functor
      ALLOCATE(dual_functor%func, SOURCE=VECTOR_DUAL_FUNCTOR_WRAPPER(input_dual_function))
    END FUNCTION set_functor_vector_dual

    !-- Scalar Functor Calling Logic --!
    MODULE PROCEDURE call_functor_scalar_integer
      SELECT TYPE (w => self%func)
        TYPE IS (SCALAR_INTEGER_FUNCTOR_WRAPPER)
          output_integer_value = w%f(input_integer_value)      
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type INTEGER")
      END SELECT
    END PROCEDURE call_functor_scalar_integer

    MODULE PROCEDURE call_functor_scalar_real
      SELECT TYPE (w => self%func)
        TYPE IS (SCALAR_REAL_FUNCTOR_WRAPPER)
          output_real_value = w%f(input_real_value)      
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type REAL")
      END SELECT
    END PROCEDURE call_functor_scalar_real

    MODULE PROCEDURE call_functor_scalar_complex
      SELECT TYPE (w => self%func)
        TYPE IS (SCALAR_COMPLEX_FUNCTOR_WRAPPER)
          output_complex_value = w%f(input_complex_value)      
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type COMPLEX")
      END SELECT
    END PROCEDURE call_functor_scalar_complex

    MODULE PROCEDURE call_functor_scalar_dual
      SELECT TYPE (w => self%func)
        TYPE IS (SCALAR_DUAL_FUNCTOR_WRAPPER)
          output_dual_value = w%f(input_dual_value)      
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type DUAL")
      END SELECT
    END PROCEDURE call_functor_scalar_dual

    !-- Vector Functor Calling Logic --!
    MODULE FUNCTION call_functor_vector_integer(self, input_integer_value) RESULT(output_integer_value)
      CLASS(Functor), INTENT(INOUT) :: self
      INTEGER, INTENT(IN) :: input_integer_value(:)
      INTEGER, ALLOCATABLE :: output_integer_value(:)
      
      SELECT TYPE (w => self%func)
        TYPE IS (VECTOR_INTEGER_FUNCTOR_WRAPPER)
          output_integer_value = w%f(input_integer_value)
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type INTEGER(:)")
      END SELECT
    END FUNCTION call_functor_vector_integer
    
    MODULE FUNCTION call_functor_vector_real(self, input_real_value) RESULT(output_real_value)
      CLASS(Functor), INTENT(INOUT) :: self
      REAL(KIND=FJEM_PRECISION), INTENT(IN) :: input_real_value(:)
      REAL(KIND=FJEM_PRECISION), ALLOCATABLE :: output_real_value(:)
      
      SELECT TYPE (w => self%func)
        TYPE IS (VECTOR_REAL_FUNCTOR_WRAPPER)
          output_real_value = w%f(input_real_value)
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type REAL(:)")
      END SELECT
    END FUNCTION call_functor_vector_real
    
    MODULE FUNCTION call_functor_vector_complex(self, input_complex_value) RESULT(output_complex_value)
      CLASS(Functor), INTENT(INOUT) :: self
      COMPLEX(KIND=FJEM_PRECISION), INTENT(IN) :: input_complex_value(:)
      COMPLEX(KIND=FJEM_PRECISION), ALLOCATABLE :: output_complex_value(:)
      
      SELECT TYPE (w => self%func)
        TYPE IS (VECTOR_COMPLEX_FUNCTOR_WRAPPER)
          output_complex_value = w%f(input_complex_value)
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type COMPLEX(:)")
      END SELECT
    END FUNCTION call_functor_vector_complex
    
    MODULE FUNCTION call_functor_vector_dual(self, input_dual_value) RESULT(output_dual_value)
      CLASS(Functor), INTENT(INOUT) :: self
      TYPE(Dual), INTENT(IN) :: input_dual_value(:)
      TYPE(Dual), ALLOCATABLE :: output_dual_value(:)
      
      SELECT TYPE (w => self%func)
        TYPE IS (VECTOR_DUAL_FUNCTOR_WRAPPER)
          output_dual_value = w%f(input_dual_value)
        CLASS DEFAULT
          CALL throw_error("Functor%call: function is not of type DUAL(:)")
      END SELECT
    END FUNCTION call_functor_vector_dual
END SUBMODULE FJEM_MATHS_TYPES_FUNCTOR_LOGIC
