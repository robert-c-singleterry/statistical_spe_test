Submodule ( confidence_interval_data_mod ) confidence_interval_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Read_Confidence_Interval_Data
!
!****************************************************************************************************
! Subroutine to read Confidence Intervals from CI.dat
! Local 
!   i      - Used for iteration
!   LU     - Unit for Newunit File I/O
!****************************************************************************************************
!
     Integer :: i, LU
!
     Success = .false.
!
     Open ( newunit=LU, file=FILE, status='old' )
     Read ( unit=LU, fmt=* ) CI%Number
     Allocate ( CI%CI(CI%Number) )
     Do i = 1, CI%Number
        Read ( unit=LU, fmt=* ) CI%CI(i)
     End Do
     Close ( unit=LU )
!
     Success = .true.
!
  End Procedure Read_Confidence_Interval_Data
!
!====================================================================================================
!
  Module Procedure get_Number
     num = CI%Number
  End Procedure get_Number
!
!====================================================================================================
!
  Module Procedure get_CI_array
     Allocate ( array(CI%Number), source=CI%CI )
  End Procedure get_CI_array
!
  Module Procedure get_CI_element
     If ( ( idx .lt. 1 )  .or.  ( idx .gt. CI%Number ) ) Then
        Error Stop "get_CI_element: input index less than 1 or greater than CI%Number"
     Else
        element = CI%CI(idx)
     End If
  End Procedure get_CI_element
!
!====================================================================================================
!
End Submodule confidence_interval_data_smod
