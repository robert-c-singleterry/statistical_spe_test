Module confidence_interval_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains Subroutines for reading and writing probability data
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: Confidence_Interval_Data
!
  Type Confidence_Interval_Data
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: CI
     Character(LEN=1024)                         :: FILE
  Contains
    Procedure :: Read_Confidence_Interval_Data
 End Type Confidence_Interval_Data
!
  Interface
     Module Subroutine Read_Confidence_Interval_Data ( CI )
       Implicit None
       Class ( Confidence_Interval_Data ), Intent(out) :: CI
     End Subroutine Read_Confidence_Interval_Data
  End Interface
!
End Module confidence_interval_data_mod
