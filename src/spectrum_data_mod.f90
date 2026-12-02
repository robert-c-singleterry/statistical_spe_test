Module spectrum_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains Data and Subroutines for drawing spectral parameters for GLE's (Equations 8a-d, 10a-d)
!****************************************************************************************************
!	
  Implicit None
!
  Private
  Public :: Spectrum_Data
!
  Type Spectrum_Data
!
     Private
!
     Integer(KIND=ikind)                         :: Number_Per_Episode
     Real(KIND=rkind), Allocatable, Dimension(:) :: J0, Gamma1, Gamma2, R0
!
  Contains
!
     Procedure, Public  :: Allocate_Spectrum_Data
     Procedure, Public  :: Deallocate_Spectrum_Data
!
     Procedure, Public  :: set_Number_Per_Episode
     Procedure, Private ::               set_J0_array,     set_J0_element
     Generic,   Public  :: set_J0     => set_J0_array,     set_J0_element
     Procedure, Private ::               set_Gamma1_array, set_Gamma1_element
     Generic,   Public  :: set_Gamma1 => set_Gamma1_array, set_Gamma1_element
     Procedure, Private ::               set_Gamma2_array, set_Gamma2_element
     Generic,   Public  :: set_Gamma2 => set_Gamma2_array, set_Gamma2_element
     Procedure, Private ::               set_R0_array,     set_R0_element
     Generic,   Public  :: set_R0     => set_R0_array,     set_R0_element
!
     Procedure, Public  :: get_Number_Per_Episode
!
     Procedure, Private ::               get_J0_array,     get_J0_element
     Generic,   Public  :: get_J0     => get_J0_array,     get_J0_element
     Procedure, Private ::               get_Gamma1_array, get_Gamma1_element
     Generic,   Public  :: get_Gamma1 => get_Gamma1_array, get_Gamma1_element
     Procedure, Private ::               get_Gamma2_array, get_Gamma2_element
     Generic,   Public  :: get_Gamma2 => get_Gamma2_array, get_Gamma2_element
     Procedure, Private ::               get_R0_array,     get_R0_element
     Generic,   Public  :: get_R0     => get_R0_array,     get_R0_element
!
  End Type Spectrum_Data
!
  Interface
!
!****************************************************************************************************
! Allocate/deallocate memory
!****************************************************************************************************
!
     Module Function Allocate_Spectrum_Data ( SD ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Logical                                :: Success
     End Function Allocate_Spectrum_Data
!
     Module Function Deallocate_Spectrum_Data ( SD ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Logical                                :: Success
     End Function Deallocate_Spectrum_Data
!
!****************************************************************************************************
! Set values array/element
!****************************************************************************************************
!
     Module Function set_Number_Per_Episode ( SD, num ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Integer(KIND=ikind),     Intent(in)    :: num
       Logical                               :: Success
     End Function set_Number_Per_Episode
!
     Module Function set_J0_array ( SD, array ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ),        Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_J0_array
!
     Module Function set_J0_element ( SD, index, element ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Integer(KIND=ikind),     Intent(in)    :: index
       Real(KIND=rkind),        Intent(in)    :: element
       Logical                                :: Success
     End Function set_J0_element
!
     Module Function set_R0_array ( SD, array ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ),        Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_R0_array
!
     Module Function set_R0_element ( SD, index, element ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Integer(KIND=ikind),     Intent(in)    :: index
       Real(KIND=rkind),        Intent(in)    :: element
       Logical                                :: Success
     End Function set_R0_element
!
     Module Function set_Gamma1_array ( SD, array ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ),        Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_Gamma1_array
!
     Module Function set_Gamma1_element ( SD, index, element ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Integer(KIND=ikind),     Intent(in)    :: index
       Real(KIND=rkind),        Intent(in)    :: element
       Logical                                :: Success
     End Function set_Gamma1_element
!
     Module Function set_Gamma2_array ( SD, array ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ),        Intent(inout) :: SD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_Gamma2_array
!
     Module Function set_Gamma2_element ( SD, index, element ) Result ( Success )
       Implicit None
       Class ( Spectrum_Data ), Intent(inout) :: SD
       Integer(KIND=ikind),     Intent(in)    :: index
       Real(KIND=rkind),        Intent(in)    :: element
       Logical                                :: Success
     End Function set_Gamma2_element
!
!****************************************************************************************************
! Get values constants
!****************************************************************************************************
!
     Module Pure Function get_Number_Per_Episode ( SD ) Result ( num )
       Implicit None
       Class ( Spectrum_Data ), Intent(in) :: SD
       Integer(KIND=ikind)                 :: num
     End Function get_Number_Per_Episode
!
!****************************************************************************************************
! Get values array/element
!****************************************************************************************************
!
     Module Pure Function get_J0_array ( SD ) Result ( array )
       Implicit None
       Class ( Spectrum_Data ),         Intent(in) :: SD
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_J0_array
!
     Module Pure Function get_J0_element ( SD, index ) Result ( element )
       Implicit None
       Class ( Spectrum_Data ), Intent(in) :: SD
       Integer(KIND=ikind),     Intent(in) :: index
       Real(KIND=rkind)                    :: element
     End Function get_J0_element
!
     Module Pure Function get_Gamma1_array ( SD ) Result ( array )
       Implicit None
       Class ( Spectrum_Data ),         Intent(in) :: SD
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Gamma1_array
!
     Module Pure Function get_Gamma1_element ( SD, index ) Result ( element )
       Implicit None
       Class ( Spectrum_Data ), Intent(in) :: SD
       Integer(KIND=ikind),     Intent(in) :: index
       Real(KIND=rkind)                    :: element
     End Function get_Gamma1_element
!
     Module Pure Function get_Gamma2_array ( SD ) Result ( array )
       Implicit None
       Class ( Spectrum_Data ),         Intent(in) :: SD
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Gamma2_array
!
     Module Pure Function get_Gamma2_element ( SD, index ) Result ( element )
       Implicit None
       Class ( Spectrum_Data ), Intent(in) :: SD
       Integer(KIND=ikind),     Intent(in) :: index
       Real(KIND=rkind)                    :: element
     End Function get_Gamma2_element
!
     Module Pure Function get_R0_array ( SD ) Result ( array )
       Implicit None
       Class ( Spectrum_Data ),         Intent(in) :: SD
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_R0_array
!
     Module Pure Function get_R0_element ( SD, index ) Result ( element )
       Implicit None
       Class ( Spectrum_Data ), Intent(in) :: SD
       Integer(KIND=ikind),     Intent(in) :: index
       Real(KIND=rkind)                    :: element
     End Function get_R0_element
!
!****************************************************************************************************
! End of interface
!****************************************************************************************************
!
  End Interface
!
End Module spectrum_data_mod
