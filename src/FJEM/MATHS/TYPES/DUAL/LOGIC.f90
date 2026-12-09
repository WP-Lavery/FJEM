SUBMODULE (FJEM_MATHS_TYPES_DUAL) FJEM_MATHS_TYPES_DUAL_LOGIC
  USE FJEM_CORE
  IMPLICIT NONE
  CONTAINS
    MODULE PROCEDURE set_dual
      dual_out%real_value = dual_real
      dual_out%nilpotent_value = dual_nilpotent 
    END PROCEDURE set_dual

    MODULE PROCEDURE dual_id
      id = 304
    END PROCEDURE dual_id

    MODULE PROCEDURE dual_name
      name = "Dual"
    END PROCEDURE dual_name

    MODULE PROCEDURE get_dual_real
      real_out = dual_in%real_value 
    END PROCEDURE

    MODULE PROCEDURE get_dual_nilpotent
      nilpotent_out = dual_in%nilpotent_value
    END PROCEDURE

    MODULE PROCEDURE write_dual
      TYPE(String) :: r_val, d_val, s_val, eps
      eps = achar(int(z'CE')) // achar(int(z'B5'))
      r_val = stringify(REAL(dtv))
      d_val = stringify(ABS(NILPOTENT(dtv)))

      IF (NILPOTENT(dtv) < 0) THEN
        s_val = "-"
      ELSE
        s_val = "+"
      END IF
      
      WRITE(unit, "(DT)", iostat=iostat, iomsg=iomsg) CONCAT([r_val, s_val, d_val, eps])
    END PROCEDURE write_dual

    !-- Mathematics Operator(+) Overloading --!
    MODULE PROCEDURE dual_plus_dual
      dual_out = Dual(dual1%real_value + dual2%real_value, &
                      dual1%nilpotent_value + dual2%nilpotent_value)
    END PROCEDURE dual_plus_dual

    MODULE PROCEDURE dual_plus_integer
      dual_out = dual_in + Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
    END PROCEDURE dual_plus_integer

    MODULE PROCEDURE integer_plus_dual
      dual_out = Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION) + dual_in
    END PROCEDURE integer_plus_dual

    MODULE PROCEDURE dual_plus_real
      dual_out = dual_in + Dual(real_in, 0.0_FJEM_PRECISION)
    END PROCEDURE dual_plus_real

    MODULE PROCEDURE real_plus_dual
      dual_out = Dual(real_in, 0.0_FJEM_PRECISION) + dual_in
    END PROCEDURE real_plus_dual

    MODULE PROCEDURE unary_dual_plus
      dual_out = dual_in
    END PROCEDURE unary_dual_plus

    !-- Mathematics Operator(-) Overloading --!
    MODULE PROCEDURE dual_minus_dual
      dual_out = Dual(dual1%real_value - dual2%real_value, &
                      dual1%nilpotent_value - dual2%nilpotent_value)
    END PROCEDURE dual_minus_dual

    MODULE PROCEDURE dual_minus_integer
      dual_out = dual_in - Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
    END PROCEDURE dual_minus_integer

    MODULE PROCEDURE integer_minus_dual
      dual_out = DUAL(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION) - dual_in
    END PROCEDURE integer_minus_dual

    MODULE PROCEDURE dual_minus_real
      dual_out = dual_in - Dual(real_in, 0.0_FJEM_PRECISION)
    END PROCEDURE dual_minus_real

    MODULE PROCEDURE real_minus_dual
      dual_out = Dual(real_in, 0.0_FJEM_PRECISION) - dual_in
    END PROCEDURE real_minus_dual

    MODULE PROCEDURE unary_dual_minus
      dual_out%real_value = dual_in%real_value * (-1.0_FJEM_PRECISION)
      dual_out%nilpotent_value = dual_in%nilpotent_value * (-1.0_FJEM_PRECISION)
    END PROCEDURE unary_dual_minus

    !-- Mathematics Operator(*) Overloading --!
    MODULE PROCEDURE dual_multiply_dual
      dual_out%real_value = dual1%real_value * dual2%real_value
      dual_out%nilpotent_value = (dual1%real_value * dual2%nilpotent_value) + &
                                 (dual1%nilpotent_value * dual2%real_value)
    END PROCEDURE dual_multiply_dual

    MODULE PROCEDURE dual_multiply_integer
      dual_out = dual_in * Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
    END PROCEDURE dual_multiply_integer

    MODULE PROCEDURE integer_multiply_dual
      dual_out = Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION) * dual_in
    END PROCEDURE integer_multiply_dual

    MODULE PROCEDURE dual_multiply_real
      dual_out = dual_in * Dual(real_in, 0.0_FJEM_PRECISION)
    END PROCEDURE dual_multiply_real

    MODULE PROCEDURE real_multiply_dual
      dual_out = Dual(real_in, 0.0_FJEM_PRECISION) * dual_in
    END PROCEDURE real_multiply_dual

    !-- Mathematics Operator(/) Overloading --!
    MODULE PROCEDURE dual_divide_dual
      dual_out = Dual(dual1%real_value / dual2%real_value, &
                     ((dual1%nilpotent_value * dual2%real_value) - &
                     (dual1%real_value * dual2%nilpotent_value)) / &
                     (dual2%real_value ** 2))
    END PROCEDURE dual_divide_dual

    MODULE PROCEDURE dual_divide_integer
      dual_out = dual_in / Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
    END PROCEDURE dual_divide_integer

    MODULE PROCEDURE integer_divide_dual
      dual_out = Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION) / dual_in
    END PROCEDURE integer_divide_dual

    MODULE PROCEDURE dual_divide_real
      dual_out = dual_in / Dual(real_in, 0.0_FJEM_PRECISION)
    END PROCEDURE dual_divide_real

    MODULE PROCEDURE real_divide_dual
      dual_out = Dual(real_in, 0.0_FJEM_PRECISION) / dual_in
    END PROCEDURE real_divide_dual

    !-- Mathematics Operator(**) Overloading --!
    MODULE PROCEDURE dual_power_dual
      REAL(KIND=FJEM_PRECISION) :: a, b, c, d, tol
      a = dual1%real_value
      b = dual1%nilpotent_value
      c = dual2%real_value
      d = dual2%nilpotent_value
      tol = 10.0_FJEM_PRECISION * EPSILON(1.0_FJEM_PRECISION)

      IF (a < tol) THEN
        IF (d > tol) THEN
          CALL throw_error("")
        ELSE IF (c < 0.0_FJEM_PRECISION) THEN
          CALL throw_error("")
        ELSE IF (0.0_FJEM_PRECISION < c .AND. c < 1.0_FJEM_PRECISION) THEN
          CALL throw_error("")
        ELSE
          IF (c > 0.0_FJEM_PRECISION) dual_out = Dual(0.0_FJEM_PRECISION, 0.0_FJEM_PRECISION)
          IF (c < tol) dual_out = Dual(1.0_FJEM_PRECISION, 0.0_FJEM_PRECISION)
          IF (c - 1.0_FJEM_PRECISION < tol) dual_out = Dual(0.0_FJEM_PRECISION, b)
        END IF
      ELSE IF (a < 0.0_FJEM_PRECISION) THEN
        CALL throw_error("THIS REQUIRES COMPLEX DUAL NUMBER IMPLEMENTATION")
      ELSE
        dual_out = Dual((a ** c), &
          (a ** (c - 1.0_FJEM_PRECISION)) * ((b * c) + (a * d * LOG(a))))
      END IF
    END PROCEDURE dual_power_dual

    MODULE PROCEDURE dual_power_integer
      dual_out = dual_in ** Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
    END PROCEDURE dual_power_integer

    MODULE PROCEDURE integer_power_dual
      dual_out = Dual(REAL(int_in, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION) ** dual_in
    END PROCEDURE integer_power_dual

    MODULE PROCEDURE dual_power_real
      dual_out = dual_in ** Dual(real_in, 0.0_FJEM_PRECISION)
    END PROCEDURE dual_power_real

    MODULE PROCEDURE real_power_dual
      dual_out = Dual(real_in, 0.0_FJEM_PRECISION) ** dual_in
    END PROCEDURE real_power_dual
END SUBMODULE FJEM_MATHS_TYPES_DUAL_LOGIC
