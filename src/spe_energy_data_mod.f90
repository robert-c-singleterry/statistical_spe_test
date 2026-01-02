Module spe_energy_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains subroutines relating to OLTARIS energy grid
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: SPE_Energy_Data
!
!****************************************************************************************************
! SPE Energy Datatype
! Number - Amount of energies in spe_energy.dat
! E      - Energy (MeV)
!****************************************************************************************************
!
  Type SPE_Energy_Data
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: E
     Character(LEN=1024)                         :: FILE
  Contains
     Procedure :: Read_SPE_Energies
  End Type SPE_Energy_Data
!
  Interface
     Module Subroutine Read_SPE_Energies ( SE )
       Implicit None
       Class ( SPE_Energy_Data ), Intent(out) :: SE
     End Subroutine Read_SPE_Energies
  End Interface
!
End Module spe_energy_data_mod
