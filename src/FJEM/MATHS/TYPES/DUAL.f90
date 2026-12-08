MODULE FJEM_MATHS_TYPES_DUAL
  USE FJEM_CORE
  IMPLICIT NONE
  PRIVATE
  PUBLIC :: Dual, REAL, NILPOTENT

  TYPE, EXTENDS(FJEM_TYPE_WRAPPER) :: Dual
    REAL(KIND=FJEM_PRECISION) :: dual_value(2, 2)
    CONTAINS
      PROCEDURE :: type_id => dual_id
      PROCEDURE :: type_name => dual_name
      PROCEDURE :: write_dual
      GENERIC :: write(formatted) => write_dual
  END TYPE

  INTERFACE Dual
    MODULE PROCEDURE set_dual
  END INTERFACE

  INTERFACE REAL
    MODULE PROCEDURE get_dual_real
  END INTERFACE

  INTERFACE NILPOTENT
    MODULE PROCEDURE get_dual_nilpotent
  END INTERFACE

  INTERFACE
    MODULE FUNCTION set_dual(dual_in) RESULT(dual_out)
      REAL(FJEM_PRECISION), INTENT(IN) :: dual_in(2)
      TYPE(Dual) :: dual_out
    END FUNCTION set_dual

    MODULE FUNCTION get_dual_real(dual_in) RESULT(real_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION) :: real_out
    END FUNCTION get_dual_real
    
    MODULE FUNCTION get_dual_nilpotent(dual_in) RESULT(nilpotent_out)
      TYPE(Dual), INTENT(IN) :: dual_in
      REAL(KIND=FJEM_PRECISION) :: nilpotent_out
    END FUNCTION get_dual_nilpotent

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
  END INTERFACE
END MODULE FJEM_MATHS_TYPES_DUAL
