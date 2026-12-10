SUBMODULE (FJEM_MATHS_TYPES_DUAL_OVERLOADING) FJEM_MATHS_TYPES_DUAL_OVERLOADING_LOGIC
  USE FJEM_CORE
  IMPLICIT NONE
  REAL(KIND=FJEM_PRECISION), PRIVATE, PARAMETER :: unit = 1.0_FJEM_PRECISION
  REAL(KIND=FJEM_PRECISION), PRIVATE, PARAMETER :: k = pi_/180.0_FJEM_PRECISION
  REAL(KIND=FJEM_PRECISION), PRIVATE, PARAMETER :: k_i = 180.0_FJEM_PRECISION/pi_
  CONTAINS
    MODULE PROCEDURE dual_sin
      dual_out = Dual(SIN(PRIMAL(dual_in)), TANGENT(dual_in) * COS(PRIMAL(dual_in)))
    END PROCEDURE dual_sin
    
    MODULE PROCEDURE dual_cos
      dual_out = Dual(COS(PRIMAL(dual_in)), -TANGENT(dual_in) * SIN(PRIMAL(dual_in)))
    END PROCEDURE dual_cos
    
    MODULE PROCEDURE dual_tan
      dual_out = Dual(TAN(PRIMAL(dual_in)), TANGENT(dual_in) * ((unit/COS(PRIMAL(dual_in))) ** 2))
    END PROCEDURE dual_tan
    
    MODULE PROCEDURE dual_asin
      dual_out = Dual(ASIN(PRIMAL(dual_in)), TANGENT(dual_in)/SQRT(unit - (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_asin
    
    MODULE PROCEDURE dual_acos
      dual_out = Dual(ACOS(PRIMAL(dual_in)), -TANGENT(dual_in)/SQRT(unit - (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_acos
    
    MODULE PROCEDURE dual_atan
      dual_out = Dual(ATAN(PRIMAL(dual_in)), TANGENT(dual_in)/(unit + (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_atan

    MODULE PROCEDURE dual_sind
      dual_out = Dual(SIND(PRIMAL(dual_in)), k * TANGENT(dual_in) * COSD(PRIMAL(dual_in)))
    END PROCEDURE dual_sind
    
    MODULE PROCEDURE dual_cosd
      dual_out = Dual(COSD(PRIMAL(dual_in)), -k * TANGENT(dual_in) * SIND(PRIMAL(dual_in)))
    END PROCEDURE dual_cosd
    
    MODULE PROCEDURE dual_tand
      dual_out = Dual(TAND(PRIMAL(dual_in)), k * TANGENT(dual_in) * ((unit/COSD(PRIMAL(dual_in))) ** 2))
    END PROCEDURE dual_tand
    
    MODULE PROCEDURE dual_asind
      dual_out = Dual(ASIND(PRIMAL(dual_in)), k_i*TANGENT(dual_in)/SQRT(unit - (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_asind
    
    MODULE PROCEDURE dual_acosd
      dual_out = Dual(ACOSD(PRIMAL(dual_in)), -k_i*TANGENT(dual_in)/SQRT(unit - (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_acosd
    
    MODULE PROCEDURE dual_atand
      dual_out = Dual(ATAND(PRIMAL(dual_in)), k_i * TANGENT(dual_in)/(unit + (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_atand
    
    MODULE PROCEDURE dual_sinh
      dual_out = Dual(SINH(PRIMAL(dual_in)), TANGENT(dual_in) * COSH(PRIMAL(dual_in)))
    END PROCEDURE dual_sinh
    
    MODULE PROCEDURE dual_cosh
      dual_out = Dual(COSH(PRIMAL(dual_in)), TANGENT(dual_in) * SINH(PRIMAL(dual_in)))
    END PROCEDURE dual_cosh
    
    MODULE PROCEDURE dual_tanh
      dual_out = Dual(TANH(PRIMAL(dual_in)), TANGENT(dual_in) * ((unit/COSH(PRIMAL(dual_in))) ** 2))
    END PROCEDURE dual_tanh
    
    MODULE PROCEDURE dual_asinh
      dual_out = Dual(ASINH(PRIMAL(dual_in)), TANGENT(dual_in)/SQRT((PRIMAL(dual_in) ** 2) + 1))
    END PROCEDURE dual_asinh
    
    MODULE PROCEDURE dual_acosh
      dual_out = Dual(ACOSH(PRIMAL(dual_in)), TANGENT(dual_in)/SQRT((PRIMAL(dual_in) ** 2) - 1))
    END PROCEDURE dual_acosh
    
    MODULE PROCEDURE dual_atanh
      dual_out = Dual(ATANH(PRIMAL(dual_in)), TANGENT(dual_in)/(unit - (PRIMAL(dual_in) ** 2)))
    END PROCEDURE dual_atanh

    MODULE PROCEDURE dual_exp
      dual_out = Dual(e_ ** PRIMAL(dual_in), TANGENT(dual_in) * (e_ ** PRIMAL(dual_in)))
    END PROCEDURE dual_exp

    MODULE PROCEDURE dual_log
      dual_out = Dual(LOG(PRIMAL(dual_in)), TANGENT(dual_in) / PRIMAL(dual_in))
    END PROCEDURE dual_log
    
    MODULE PROCEDURE dual_log10
      dual_out = Dual(LOG10(PRIMAL(dual_in)), TANGENT(dual_in) / (PRIMAL(dual_in) * LOG(10)))
    END PROCEDURE dual_log10

    MODULE PROCEDURE dual_sqrt
      IF (PRIMAL(dual_in) == CMPLX(0.0_FJEM_PRECISION, 0.0_FJEM_PRECISION, KIND=FJEM_PRECISION)) THEN
        IF (TANGENT(dual_in) == CMPLX(0.0_FJEM_PRECISION, 0.0_FJEM_PRECISION, KIND=FJEM_PRECISION)) THEN
          dual_out = Dual(0, 0)
        ELSE
          CALL throw_error("Square root of pure tangent number does not exist")
        END IF
      ELSE
        dual_out = Dual(SQRT(PRIMAL(dual_in)), &
                        TANGENT(dual_in) / (2.0_FJEM_PRECISION * SQRT(PRIMAL(dual_in))))
      END IF
    END PROCEDURE dual_sqrt

    MODULE PROCEDURE dual_hypot
      dual_out = SQRT((dual1 ** 2) + (dual2 ** 2))
    END PROCEDURE dual_hypot
END SUBMODULE FJEM_MATHS_TYPES_DUAL_OVERLOADING_LOGIC
