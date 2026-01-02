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
     Type ( Spectrum_Data ) :: SD
     Type ( Fluence_Data )  :: FD
  Contains
     Procedure :: Allocate_Small_GLE, Deallocate_Small_GLE, Number_Small_GLE
  End Type Small_GLE_Data
!
  Interface
!
     Module Subroutine Allocate_Small_GLE ( name, NumEnergyChannels )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: NumEnergyChannels
     End Subroutine Allocate_Small_GLE
!
     Module Subroutine Deallocate_Small_GLE ( name )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
     End Subroutine Deallocate_Small_GLE
!
     Module Function Number_Small_GLE ( name, N ) Result ( res )
       Implicit None
       Class ( Small_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),      Intent(in)    :: N
       Integer(KIND=ikind)                     :: res
     End Function Number_Small_GLE
!
  End Interface
!
End Module small_gle_data_mod
