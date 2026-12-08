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

    !-- Vector Functor Constructor Logic --!
    MODULE PROCEDURE set_functor_integer
      ALLOCATE(integer_functor%func, SOURCE=INTEGER_FUNCTOR_WRAPPER(input_integer_function))
    END PROCEDURE set_functor_integer
    
    MODULE PROCEDURE set_functor_real
      ALLOCATE(real_functor%func, SOURCE=REAL_FUNCTOR_WRAPPER(input_real_function))
    END PROCEDURE set_functor_real
    
    MODULE PROCEDURE set_functor_complex
      ALLOCATE(complex_functor%func, SOURCE=COMPLEX_FUNCTOR_WRAPPER(input_complex_function))
    END PROCEDURE set_functor_complex
    
    MODULE PROCEDURE set_functor_dual
      ALLOCATE(dual_functor%func, SOURCE=DUAL_FUNCTOR_WRAPPER(input_dual_function))
    END PROCEDURE set_functor_dual
END SUBMODULE FJEM_MATHS_TYPES_FUNCTOR_LOGIC
