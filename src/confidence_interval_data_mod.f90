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
!
     Private
!
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: CI
!
  Contains
!
     Procedure, Public  :: Read_Confidence_Interval_Data
     Procedure, Public  :: get_Number
     Procedure, Private ::           get_CI_array, get_CI_element
     Generic,   Public  :: get_CI => get_CI_array, get_CI_element
!
  End Type Confidence_Interval_Data
!
  Interface
!
     Module Function Read_Confidence_Interval_Data ( CI, FILE ) Result ( Success )
       Implicit None
       Class ( Confidence_Interval_Data ), Intent(out) :: CI
       Character(LEN=*),                   Intent(in)  :: FILE
       Logical                                         :: Success
     End Function Read_Confidence_Interval_Data
!
     Module Pure Function get_Number ( CI ) Result ( num )
       Implicit None
       Class ( Confidence_Interval_Data ), Intent(in) :: CI
       Integer(KIND=ikind)                            :: num
     End Function get_Number
!
     Module Pure Function get_CI_array ( CI ) Result ( array )
       Implicit None
       Class ( Confidence_Interval_Data ), Intent(in) :: CI
       Real(KIND=rkind), Allocatable, Dimension(:)    :: array
     End Function get_CI_array
!
     Module Pure Function get_CI_element ( CI, idx ) Result ( element )
       Implicit None
       Class ( Confidence_Interval_Data ), Intent(in) :: CI
       Integer(KIND=ikind),                Intent(in) :: idx
       Real(KIND=rkind)                               :: element
     End Function get_CI_element
!
  End Interface
!
End Module confidence_interval_data_mod
