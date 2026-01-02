Submodule ( confidence_interval_data_mod ) confidence_interval_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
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
     CI%FILE = 'CI.dat'
     Open ( newunit=LU, file=CI%FILE, status='old' )
     Read ( unit=LU, fmt=* ) CI%Number
     Allocate ( CI%CI(CI%Number) )
     Do i = 1, CI%Number
        Read ( unit=LU, fmt=* ) CI%CI(i)
     End Do
     Close ( unit=LU )
!
  End Procedure Read_Confidence_Interval_Data
!
End Submodule confidence_interval_data_smod
