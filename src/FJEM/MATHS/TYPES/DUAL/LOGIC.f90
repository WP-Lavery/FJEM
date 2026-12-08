SUBMODULE (FJEM_MATHS_TYPES_DUAL) FJEM_MATHS_TYPES_DUAL_LOGIC
  USE FJEM_CORE
  IMPLICIT NONE
  CONTAINS
    MODULE PROCEDURE set_dual
      dual_out%dual_value = RESHAPE([dual_in(1), 0.0_FJEM_PRECISION, dual_in(2), dual_in(1)], [2, 2]) 
    END PROCEDURE set_dual

    MODULE PROCEDURE get_dual_real
      real_out = dual_in%dual_value(1, 1)
    END PROCEDURE get_dual_real

    MODULE PROCEDURE get_dual_nilpotent
      nilpotent_out = dual_in%dual_value(1, 2)
    END PROCEDURE get_dual_nilpotent

    MODULE PROCEDURE dual_id
      id = 304
    END PROCEDURE dual_id

    MODULE PROCEDURE dual_name
      name = "Dual"
    END PROCEDURE dual_name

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
END SUBMODULE FJEM_MATHS_TYPES_DUAL_LOGIC
