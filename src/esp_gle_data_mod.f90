Module esp_gle_data_mod
!
  Use kind_parameters_mod
  Use spectrum_data_mod
  Use fluence_data_mod
!
!****************************************************************************************************
! Contains Subroutines for constructing/destructing ESP's and ESP GLE datatype 
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: ESP_GLE_Data
!
!****************************************************************************************************
! ESP GLE Datatype
! SD - Spectral Parameters
! FD - Fluence Data
!****************************************************************************************************
!
  Type ESP_GLE_Data
     Type ( Spectrum_Data ) :: SD
     Type ( Fluence_Data )  :: FD
  Contains
     Procedure :: Allocate_ESP_GLE, Deallocate_ESP_GLE, Number_ESP_GLE
  End Type ESP_GLE_Data
!
  Interface
!
     Module Subroutine Allocate_ESP_GLE ( name, NumEnergyChannels )
       Implicit None
       Class ( ESP_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),    Intent(in)    :: NumEnergyChannels
     End Subroutine Allocate_ESP_GLE
!
     Module Subroutine Deallocate_ESP_GLE ( name )
       Implicit None
       Class ( ESP_GLE_Data ), Intent(inout) :: name
     End Subroutine Deallocate_ESP_GLE
!
     Module Function Number_ESP_GLE ( name, N ) Result ( res )
       Implicit None
       Class ( ESP_GLE_Data ), Intent(inout) :: name
       Integer(KIND=ikind),    Intent(in)    :: N
       Integer(KIND=ikind)                   :: res
     End Function Number_ESP_GLE
!
  End Interface
!
End Module esp_gle_data_mod
