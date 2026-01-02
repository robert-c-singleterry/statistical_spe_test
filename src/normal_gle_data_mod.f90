Module normal_gle_data_mod
!
  Use kind_parameters_mod
  Use spectrum_data_mod
  Use fluence_data_mod
!
!****************************************************************************************************
! Contains Subroutines for constructing/destructing normal GLE's and normal GLE datatype 
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: Normal_GLE_Data
!
!****************************************************************************************************
! Normal GLE Datatype
! SD - Spectral Parameters
! FD - Fluence Data
!****************************************************************************************************
!
  Type Normal_GLE_Data
     Type ( Spectrum_Data ) :: SD
     Type ( Fluence_Data )  :: FD
  Contains
     Procedure :: Allocate_Normal_GLE, Deallocate_Normal_GLE
  End Type Normal_GLE_Data
!
  Interface
!
     Module Subroutine Allocate_Normal_GLE ( name, NumEnergyChannels )
       Implicit None
       Class ( Normal_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),       Intent(in)    :: NumEnergyChannels
     End Subroutine Allocate_Normal_GLE
!
     Module Subroutine Deallocate_Normal_GLE ( name )
       Implicit None
       Class ( Normal_GLE_Data ), Intent(inout) :: name
     End Subroutine Deallocate_Normal_GLE
!
  End Interface
!
End Module normal_gle_data_mod
