PROGRAM TEST_HEAD
  IMPLICIT NONE

  INTEGER :: using_runner

  CALL GET_ENVIRONMENT_VARIABLE("FPM_USING_RUNNER", status=using_runner)

  IF (using_runner == 1) THEN
    PRINT *, "To run the FJEM test suite, please run the response script using: 'fpm @test'."
    CALL EXECUTE_COMMAND_LINE("./test/TEST_KILL.sh")
  ELSE IF (using_runner == 2) THEN
    PRINT *, "ERROR: Processor does not support the use of environment variables."
    CALL EXECUTE_COMMAND_LINE("./test/TEST_KILL.sh")
  END IF

END PROGRAM TEST_HEAD
