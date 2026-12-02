Module small_gle_data_mod
!
  Use kind_parameters_mod
  Use spectrum_data_mod
  Use fluence_data_mod
!
!****************************************************************************************************
! Contains Subroutines for constructing/destructing small GLE's and small GLE datatype 
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: Small_GLE_Data
!
!****************************************************************************************************
! Small GLE Datatype
! SD - Spectral Parameters
! FD - Fluence Data
!****************************************************************************************************
!
  Type Small_GLE_Data
!
     Private
!
     Type ( Spectrum_Data ) :: SD
     Type ( Fluence_Data )  :: FD
!
  Contains
!
     Procedure, Public  :: Allocate_Small_GLE
     Procedure, Public  :: Deallocate_Small_GLE
!
     Procedure, Public  :: get_Number_Small_GLE
!
     Procedure, Public  :: set_SD_Number_Per_Episode
     Procedure, Private ::                  set_SD_J0_array,     set_SD_J0_element
     Generic,   Public  :: set_SD_J0     => set_SD_J0_array,     set_SD_J0_element
     Procedure, Private ::                  set_SD_R0_array,     set_SD_R0_element
     Generic,   Public  :: set_SD_R0     => set_SD_R0_array,     set_SD_R0_element
     Procedure, Private ::                  set_SD_Gamma1_array, set_SD_Gamma1_element
     Generic,   Public  :: set_SD_Gamma1 => set_SD_Gamma1_array, set_SD_Gamma1_element
     Procedure, Private ::                  set_SD_Gamma2_array, set_SD_Gamma2_element
     Generic,   Public  :: set_SD_Gamma2 => set_SD_Gamma2_array, set_SD_Gamma2_element
!
     Procedure, Public  :: get_SD_Number_Per_Episode
     Procedure, Private ::                  get_SD_J0_array,     get_SD_J0_element
     Generic,   Public  :: get_SD_J0     => get_SD_J0_array,     get_SD_J0_element
     Procedure, Private ::                  get_SD_R0_array,     get_SD_R0_element
     Generic,   Public  :: get_SD_R0     => get_SD_R0_array,     get_SD_R0_element
     Procedure, Private ::                  get_SD_Gamma1_array, get_SD_Gamma1_element
     Generic,   Public  :: get_SD_Gamma1 => get_SD_Gamma1_array, get_SD_Gamma1_element
     Procedure, Private ::                  get_SD_Gamma2_array, get_SD_Gamma2_element
     Generic,   Public  :: get_SD_Gamma2 => get_SD_Gamma2_array, get_SD_Gamma2_element
!
     Procedure, Public  :: set_FD_Fluence

     Procedure, Private ::                   get_FD_Fluence_array, get_FD_Fluence_by_channel_number, get_FD_Fluence_element
     Generic,   Public  :: get_FD_Fluence => get_FD_Fluence_array, get_FD_Fluence_by_channel_number, get_FD_Fluence_element
     Procedure, Public  :: get_FD_Number_Per_Episode
     Procedure, Public  :: get_FD_Number_Channels
!
  End Type Small_GLE_Data
!
  Interface
!
!****************************************************************************************************
! Allocate and Deallocate the memory
!****************************************************************************************************
!
     Module Function Allocate_Small_GLE ( name, NumEnergyChannels ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: NumEnergyChannels
       Logical                                 :: Success
     End Function Allocate_Small_GLE
!
     Module Function Deallocate_Small_GLE ( name ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Logical                                 :: Success
     End Function Deallocate_Small_GLE
!
!****************************************************************************************************
! Get constants
!****************************************************************************************************
!
     Module Pure Function get_Number_Small_GLE ( name, N ) Result ( res )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind),      Intent(in) :: N
       Integer(KIND=ikind)                  :: res
     End Function get_Number_Small_GLE
!
!****************************************************************************************************
! Set values array/element
!****************************************************************************************************
!
     Module Function set_SD_Number_Per_Episode ( name, val ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: val
       Logical                                 :: Success
     End Function set_SD_Number_Per_Episode
!
     Module Function set_SD_J0_array ( name, array ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ),       Intent(inout) :: name
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_SD_J0_array
!
     Module Function set_SD_J0_element ( name, index, element ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: index
       Real(KIND=rkind),         Intent(in)    :: element
       Logical                                 :: Success
     End Function set_SD_J0_element
!
     Module Function set_SD_R0_array ( name, array ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ),       Intent(inout) :: name
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_SD_R0_array
!
     Module Function set_SD_R0_element ( name, index, element ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: index
       Real(KIND=rkind),         Intent(in)    :: element
       Logical                                 :: Success
     End Function set_SD_R0_element
!
     Module Function set_SD_Gamma1_array ( name, array ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ),       Intent(inout) :: name
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_SD_Gamma1_array
!
     Module Function set_SD_Gamma1_element ( name, index, element ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: index
       Real(KIND=rkind),         Intent(in)    :: element
       Logical                                 :: Success
     End Function set_SD_Gamma1_element
!
     Module Function set_SD_Gamma2_array ( name, array ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ),       Intent(inout) :: name
       Real(KIND=rkind), Dimension(:), Intent(in)    :: array
       Logical                                       :: Success
     End Function set_SD_Gamma2_array
!
     Module Function set_SD_Gamma2_element ( name, index, element ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: index
       Real(KIND=rkind),         Intent(in)    :: element
       Logical                                 :: Success
     End Function set_SD_Gamma2_element
!
!****************************************************************************************************
! Get SD values array/element
!****************************************************************************************************
!
     Module Pure Function get_SD_Number_Per_Episode ( name ) Result ( num )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind)                  :: num
     End Function get_SD_Number_Per_Episode
!
     Module Pure Function get_SD_J0_array ( name ) Result ( array )
       Implicit None
       Class ( Small_GLE_Data ),        Intent(in) :: name
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_SD_J0_array
!
     Module Pure Function get_SD_J0_element ( name, index ) Result ( element )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind),      Intent(in) :: index
       Real(KIND=rkind)                     :: element
     End Function get_SD_J0_element
!
     Module Pure Function get_SD_R0_array ( name ) Result ( array )
       Implicit None
       Class ( Small_GLE_Data ),        Intent(in) :: name
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_SD_R0_array
!
     Module Pure Function get_SD_R0_element ( name, index ) Result ( element )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind),      Intent(in) :: index
       Real(KIND=rkind)                     :: element
     End Function get_SD_R0_element
!
     Module Pure Function get_SD_Gamma1_array ( name ) Result ( array )
       Implicit None
       Class ( Small_GLE_Data ),        Intent(in) :: name
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_SD_Gamma1_array
!
     Module Pure Function get_SD_Gamma1_element ( name, index ) Result ( element )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind),      Intent(in) :: index
       Real(KIND=rkind)                     :: element
     End Function get_SD_Gamma1_element
!
     Module Pure Function get_SD_Gamma2_array ( name ) Result ( array )
       Implicit None
       Class ( Small_GLE_Data ),        Intent(in) :: name
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_SD_Gamma2_array
!
     Module Pure Function get_SD_Gamma2_element ( name, index ) Result ( element )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind),      Intent(in) :: index
       Real(KIND=rkind)                     :: element
     End Function get_SD_Gamma2_element
!
!****************************************************************************************************
! Set FD values
!****************************************************************************************************
!
     Module Function set_FD_Fluence ( name, idx1, idx2, val ) Result ( Success )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: idx1, idx2
       Real(KIND=rkind),         Intent(in)    :: val
       Logical                                 :: Success
     End Function set_FD_Fluence
!
!****************************************************************************************************
! Get FD values/constants
!****************************************************************************************************
!
     Module Pure Function get_FD_Fluence_array ( name ) Result ( array )
       Implicit None
       Class ( Small_GLE_Data ),          Intent(in) :: name
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_FD_Fluence_array
!
     Module Pure Function get_FD_Fluence_by_channel_number ( name, idx ) Result ( array )
       Implicit None
       Class ( Small_GLE_Data ),        Intent(in) :: name
       Integer(KIND=ikind),             Intent(in) :: idx
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_FD_Fluence_by_channel_number
!
     Module Pure Function get_FD_Fluence_element ( name, idx1, idx2 ) Result ( element )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind),      Intent(in) :: idx1, idx2
       Real(KIND=rkind)                     :: element
     End Function get_FD_Fluence_element
!
     Module Pure Function get_FD_Number_Per_Episode ( name ) Result ( num )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind)                  :: num
     End Function get_FD_Number_Per_Episode
!
     Module Pure Function get_FD_Number_Channels ( name ) Result ( num )
       Implicit None
       Class ( Small_GLE_Data ), Intent(in) :: name
       Integer(KIND=ikind)                  :: num
     End Function get_FD_Number_Channels
!
  End Interface
!
End Module small_gle_data_mod
