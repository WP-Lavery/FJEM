MODULE FJEM_MATHS_TYPES_DUAL_OVERLOADING
  USE FJEM_CORE
  USE FJEM_MATHS_TYPES_DUAL
  IMPLICIT NONE

  INTERFACE SIN
    MODULE PROCEDURE dual_sin
  END INTERFACE
  
  INTERFACE COS
    MODULE PROCEDURE dual_cos
  END INTERFACE
  
  INTERFACE TAN
    MODULE PROCEDURE dual_tan
  END INTERFACE
  
  INTERFACE ASIN
    MODULE PROCEDURE dual_asin
  END INTERFACE
  
  INTERFACE ACOS
    MODULE PROCEDURE dual_acos
  END INTERFACE
  
  INTERFACE ATAN
    MODULE PROCEDURE dual_atan
  END INTERFACE
  
  INTERFACE SIND
    MODULE PROCEDURE dual_sind
  END INTERFACE
  
  INTERFACE COSD
    MODULE PROCEDURE dual_cosd
  END INTERFACE
  
  INTERFACE TAND
    MODULE PROCEDURE dual_tand
  END INTERFACE
  
  INTERFACE ASIND
    MODULE PROCEDURE dual_asind
  END INTERFACE
  
  INTERFACE ACOSD
    MODULE PROCEDURE dual_acosd
  END INTERFACE
  
  INTERFACE ATAND
    MODULE PROCEDURE dual_atand
  END INTERFACE

  INTERFACE SINH
    MODULE PROCEDURE dual_sinh
  END INTERFACE

  INTERFACE COSH
    MODULE PROCEDURE dual_cosh
  END INTERFACE

  INTERFACE TANH
    MODULE PROCEDURE dual_tanh
  END INTERFACE

  INTERFACE ASINH
    MODULE PROCEDURE dual_asinh
  END INTERFACE

  INTERFACE ACOSH
    MODULE PROCEDURE dual_acosh
  END INTERFACE

  INTERFACE ATANH
    MODULE PROCEDURE dual_atanh
  END INTERFACE

  INTERFACE EXP
    MODULE PROCEDURE dual_exp
  END INTERFACE

  INTERFACE LOG
    MODULE PROCEDURE dual_log
  END INTERFACE

  INTERFACE LOG10
    MODULE PROCEDURE dual_log10
  END INTERFACE

  INTERFACE SQRT
    MODULE PROCEDURE dual_sqrt
  END INTERFACE

  INTERFACE HYPOT
    MODULE PROCEDURE dual_hypot
  END INTERFACE

  INTERFACE
    MODULE FUNCTION dual_sin(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_sin
    
    MODULE FUNCTION dual_cos(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_cos
    
    MODULE FUNCTION dual_tan(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_tan
    
    MODULE FUNCTION dual_asin(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_asin
    
    MODULE FUNCTION dual_acos(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_acos
    
    MODULE FUNCTION dual_atan(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_atan
    
    MODULE FUNCTION dual_sind(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_sind
    
    MODULE FUNCTION dual_cosd(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_cosd
    
    MODULE FUNCTION dual_tand(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_tand
    
    MODULE FUNCTION dual_asind(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_asind
    
    MODULE FUNCTION dual_acosd(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_acosd
    
    MODULE FUNCTION dual_atand(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_atand
    
    MODULE FUNCTION dual_sinh(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_sinh
    
    MODULE FUNCTION dual_cosh(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_cosh
    
    MODULE FUNCTION dual_tanh(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_tanh
    
    MODULE FUNCTION dual_asinh(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_asinh
    
    MODULE FUNCTION dual_acosh(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_acosh
    
    MODULE FUNCTION dual_atanh(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_atanh
    
    MODULE FUNCTION dual_exp(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_exp
    
    MODULE FUNCTION dual_log(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_log
    
    MODULE FUNCTION dual_log10(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_log10
    
    MODULE FUNCTION dual_sqrt(dual_in) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      TYPE(Dual) :: dual_out
    END FUNCTION dual_sqrt
    
    MODULE FUNCTION dual_hypot(dual1, dual2) RESULT(dual_out)
      TYPE(Dual), INTENT(IN) :: dual1, dual2
      TYPE(Dual) :: dual_out
    END FUNCTION dual_hypot
  END INTERFACE
END MODULE FJEM_MATHS_TYPES_DUAL_OVERLOADING
