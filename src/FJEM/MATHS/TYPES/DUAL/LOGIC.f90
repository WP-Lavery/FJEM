SUBMODULE (FJEM_MATHS_TYPES_DUAL) FJEM_MATHS_TYPES_DUAL_LOGIC
  USE FJEM_CORE
  IMPLICIT NONE
  CONTAINS
    MODULE PROCEDURE dual_id
      id = 304
    END PROCEDURE dual_id

    MODULE PROCEDURE dual_name
      name = "Dual"
    END PROCEDURE dual_name
    
    MODULE PROCEDURE set_dual
      SELECT TYPE (p => dual_primal)
        TYPE IS (INTEGER)
          dual_out%primal = CMPLX(REAL(p, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
        TYPE IS (REAL(KIND=FJEM_PRECISION))
          dual_out%primal = CMPLX(p, 0.0_FJEM_PRECISION)
        TYPE IS (COMPLEX(KIND=FJEM_PRECISION))
          dual_out%primal = p
        CLASS DEFAULT
          CALL throw_error("Dual Constructor: Primal component is not a valid type.")
      END SELECT
      
      SELECT TYPE (t => dual_tangent)
        TYPE IS (INTEGER)
          dual_out%tangent = CMPLX(REAL(t, KIND=FJEM_PRECISION), 0.0_FJEM_PRECISION)
        TYPE IS (REAL(KIND=FJEM_PRECISION))
          dual_out%tangent = CMPLX(t, 0.0_FJEM_PRECISION)
        TYPE IS (COMPLEX(KIND=FJEM_PRECISION))
          dual_out%tangent = t
        CLASS DEFAULT
          CALL throw_error("Dual Constructor: Tangent component is not a valid type.")
      END SELECT
    END PROCEDURE set_dual

    MODULE PROCEDURE get_dual_primal
      primal_out = dual_in%primal      
    END PROCEDURE

    MODULE PROCEDURE get_dual_tangent
      tangent_out = dual_in%tangent
    END PROCEDURE

    MODULE PROCEDURE get_dual_real
      real_out = dual_in%primal%re
    END PROCEDURE

    MODULE PROCEDURE get_dual_nilpotent
      nilpotent_out = dual_in%tangent%re
    END PROCEDURE

    MODULE PROCEDURE get_dual_imaginary
      imaginary_out = dual_in%primal%im
    END PROCEDURE

    MODULE PROCEDURE get_dual_nilimag
      nilimag_out = dual_in%tangent%im
    END PROCEDURE

    MODULE PROCEDURE write_dual
      TYPE(String) :: eps
      TYPE(String) :: real_val, nilpotent_val, imaginary_val, nilimag_val
      TYPE(String) :: nilpotent_sign, imaginary_sign, nilimag_sign
      TYPE(String) :: res
      eps = achar(int(z'CE')) // achar(int(z'B5'))

      nilpotent_sign = String("+")
      imaginary_sign = String("+")
      nilimag_sign = String("+")

      real_val = stringify(REAL(dtv))
      nilpotent_val = stringify(ABS(NILPOTENT(dtv)))
      imaginary_val = stringify(ABS(AIMAG(dtv)))
      nilimag_val = stringify(ABS(NILIMAG(dtv)))

      IF (NILPOTENT(dtv) < 0) nilpotent_sign = "-"
      IF (AIMAG(dtv) < 0) imaginary_sign = "-"
      IF (NILIMAG(dtv) < 0) nilimag_sign = "-"

      res = CONCAT([real_val])
      IF (AIMAG(dtv) /= 0.0_FJEM_PRECISION) res = CONCAT([res, imaginary_sign, imaginary_val, String("i")])
      res = CONCAT([res, nilpotent_sign, nilpotent_val, eps])
      IF (nilimag(dtv) /= 0.0_FJEM_PRECISION) res = CONCAT([res, nilimag_sign, nilimag_val, String("i"), eps])

      WRITE(unit, "(DT)", iostat=iostat, iomsg=iomsg) res
    END PROCEDURE write_dual

    !-- Mathematics Operator(+) Overloading --!
    MODULE PROCEDURE dual_plus_dual
      dual_out = Dual(PRIMAL(dual1) + PRIMAL(dual2), TANGENT(dual1) + TANGENT(dual2))
    END PROCEDURE dual_plus_dual

    MODULE PROCEDURE dual_plus_integer
      dual_out = dual_in + Dual(int_in, 0)
    END PROCEDURE dual_plus_integer

    MODULE PROCEDURE integer_plus_dual
      dual_out = Dual(int_in, 0) + dual_in
    END PROCEDURE integer_plus_dual

    MODULE PROCEDURE dual_plus_real
      dual_out = dual_in + Dual(real_in, 0)
    END PROCEDURE dual_plus_real

    MODULE PROCEDURE real_plus_dual
      dual_out = Dual(real_in, 0) + dual_in
    END PROCEDURE real_plus_dual

    MODULE PROCEDURE unary_dual_plus
      dual_out = dual_in
    END PROCEDURE unary_dual_plus

    !-- Mathematics Operator(-) Overloading --!
    MODULE PROCEDURE dual_minus_dual
      dual_out = Dual(PRIMAL(dual1) - PRIMAL(dual2), TANGENT(dual1) - TANGENT(dual2))
    END PROCEDURE dual_minus_dual

    MODULE PROCEDURE dual_minus_integer
      dual_out = dual_in - Dual(int_in, 0)
    END PROCEDURE dual_minus_integer

    MODULE PROCEDURE integer_minus_dual
      dual_out = DUAL(int_in, 0) - dual_in
    END PROCEDURE integer_minus_dual

    MODULE PROCEDURE dual_minus_real
      dual_out = dual_in - Dual(real_in, 0)
    END PROCEDURE dual_minus_real

    MODULE PROCEDURE real_minus_dual
      dual_out = Dual(real_in, 0) - dual_in
    END PROCEDURE real_minus_dual

    MODULE PROCEDURE unary_dual_minus
      dual_out%primal = PRIMAL(dual_in) * (-1.0_FJEM_PRECISION)
      dual_out%tangent = TANGENT(dual_in) * (-1.0_FJEM_PRECISION)
    END PROCEDURE unary_dual_minus

    !-- Mathematics Operator(*) Overloading --!
    MODULE PROCEDURE dual_multiply_dual
      dual_out%primal = PRIMAL(dual1) * PRIMAL(dual2)
      dual_out%tangent = (PRIMAL(dual1) * TANGENT(dual2)) + (TANGENT(dual1) * PRIMAL(dual2))
    END PROCEDURE dual_multiply_dual

    MODULE PROCEDURE dual_multiply_integer
      dual_out = dual_in * Dual(int_in, 0)
    END PROCEDURE dual_multiply_integer

    MODULE PROCEDURE integer_multiply_dual
      dual_out = Dual(int_in, 0) * dual_in
    END PROCEDURE integer_multiply_dual

    MODULE PROCEDURE dual_multiply_real
      dual_out = dual_in * Dual(real_in, 0)
    END PROCEDURE dual_multiply_real

    MODULE PROCEDURE real_multiply_dual
      dual_out = Dual(real_in, 0) * dual_in
    END PROCEDURE real_multiply_dual

    !-- Mathematics Operator(/) Overloading --!
    MODULE PROCEDURE dual_divide_dual
      dual_out = Dual(PRIMAL(dual1) / PRIMAL(dual2), &
                     ((TANGENT(dual1) * PRIMAL(dual2)) - &
                     (PRIMAL(dual1) * TANGENT(dual2))) / &
                     (PRIMAL(dual2) ** 2))
    END PROCEDURE dual_divide_dual

    MODULE PROCEDURE dual_divide_integer
      dual_out = dual_in / Dual(int_in, 0)
    END PROCEDURE dual_divide_integer

    MODULE PROCEDURE integer_divide_dual
      dual_out = Dual(int_in, 0) / dual_in
    END PROCEDURE integer_divide_dual

    MODULE PROCEDURE dual_divide_real
      dual_out = dual_in / Dual(real_in, 0)
    END PROCEDURE dual_divide_real

    MODULE PROCEDURE real_divide_dual
      dual_out = Dual(real_in, 0) / dual_in
    END PROCEDURE real_divide_dual

    !-- Mathematics Operator(**) Overloading --!
    MODULE PROCEDURE dual_power_dual
      COMPLEX(KIND=FJEM_PRECISION), PARAMETER :: c_zero = CMPLX(0.0_FJEM_PRECISION, 0.0_FJEM_PRECISION)
      COMPLEX(KIND=FJEM_PRECISION) :: z_p, z_t, w_p, w_t
      INTEGER :: n_int
      z_p = PRIMAL(dual1)
      z_t = TANGENT(dual1)
      w_p = PRIMAL(dual2)
      w_t = TANGENT(dual2)

      !-- Case 1: Primal part of base is 0 --!
      IF (z_p == c_zero) THEN
        !-- Case 1.1: Entire base is 0 --!
        IF(z_t == c_zero) THEN
          !-- Case 1.11: Exponent is 0^w --!
          IF (w_p%re > 0) THEN
            dual_out = Dual(0, 0)
          !-- Case 1.12: Exponent is 0^0 (Taken as 1) --!
          ELSE IF (w_p == c_zero .AND. w_t == c_zero) THEN
            dual_out = Dual(1, 0)
          !-- Case 1.13: Division by 0 error --!
          ELSE
            CALL throw_error("Dual Exponent Error: Division by 0")
          END IF
          RETURN
        END IF

        !-- Case 1.2: Purely tangent base --!
        IF (w_t == c_zero .AND. w_p%im == 0.0_FJEM_PRECISION) THEN
          IF (w_p%re < 0.0_FJEM_PRECISION) THEN
            CALL throw_error("Dual Exponent Error: Negative exponent of a pure tangent base")
          ELSE IF (AINT(w_p%re) /= w_p%re) THEN
            CALL throw_error("Dual Exponent Error: Fractional exponent of a pure tangent base")
          ELSE
            n_int = NINT(w_p%re)
            SELECT CASE (n_int)
            CASE (0)
              dual_out = Dual(1, 0)
            CASE (1)
              dual_out = Dual(0, z_t)
            CASE DEFAULT
              dual_out = Dual(0, 0)
            END SELECT
          END IF
          RETURN
        END IF
        CALL throw_error("Dual Exponent Error: Unclassifiable exponential of a pure tangent base")
      END IF

      dual_out = Dual(z_p ** w_p, (z_p ** w_p) * (((w_p * z_t)/z_p) + (w_t * LOG(z_p))))
    END PROCEDURE dual_power_dual

    MODULE PROCEDURE dual_power_integer
      dual_out = dual_in ** Dual(int_in, 0)
    END PROCEDURE dual_power_integer

    MODULE PROCEDURE integer_power_dual
      dual_out = Dual(int_in, 0) ** dual_in
    END PROCEDURE integer_power_dual

    MODULE PROCEDURE dual_power_real
      dual_out = dual_in ** Dual(real_in, 0)
    END PROCEDURE dual_power_real

    MODULE PROCEDURE real_power_dual
      dual_out = Dual(real_in, 0) ** dual_in
    END PROCEDURE real_power_dual

    !-- Comparison Operator (==) Overloading --!
    MODULE PROCEDURE dual_compare_dual
      IF (REAL(dual1) /= REAL(dual2)) THEN
        logical_out = .FALSE.
      ELSE IF (NILPOTENT(dual1) /= NILPOTENT(dual2)) THEN
        logical_out = .FALSE.
      ELSE IF (AIMAG(dual1) /= AIMAG(dual2)) THEN
        logical_out = .FALSE.
      ELSE IF (NILIMAG(dual1) /= NILIMAG(dual2)) THEN
        logical_out = .FALSE.
      ELSE
        logical_out = .TRUE.
      END IF
    END PROCEDURE dual_compare_dual

    MODULE PROCEDURE dual_compare_integer
      logical_out = dual_in == Dual(integer_in, 0)
    END PROCEDURE dual_compare_integer
    
    MODULE PROCEDURE integer_compare_dual
      logical_out = Dual(integer_in, 0) == dual_in
    END PROCEDURE integer_compare_dual
    
    MODULE PROCEDURE dual_compare_real
      logical_out = dual_in == Dual(real_in, 0)
    END PROCEDURE dual_compare_real
    
    MODULE PROCEDURE real_compare_dual
      logical_out = Dual(real_in, 0) == dual_in
    END PROCEDURE real_compare_dual
    
    MODULE PROCEDURE dual_compare_complex
      logical_out = dual_in == Dual(complex_in, 0)
    END PROCEDURE dual_compare_complex
    
    MODULE PROCEDURE complex_compare_dual
      logical_out = Dual(complex_in, 0) == dual_in
    END PROCEDURE complex_compare_dual
END SUBMODULE FJEM_MATHS_TYPES_DUAL_LOGIC
