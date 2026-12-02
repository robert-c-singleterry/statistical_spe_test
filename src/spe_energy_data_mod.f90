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
!
     Private
!
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: E
!
  Contains
!
     Procedure, Public  :: Read_SPE_Energies
     Procedure, Public  :: get_Number
     Procedure, Public  :: get_E
!
  End Type SPE_Energy_Data
!
  Interface
!
     Module Function Read_SPE_Energies ( SE, FILE ) Result ( Success )
       Implicit None
       Class ( SPE_Energy_Data ), Intent(out) :: SE
       Character(LEN=*),          Intent(in)  :: FILE
       Logical                                :: Success
     End Function Read_SPE_Energies
!
     Module Pure Function get_Number ( SE ) Result ( num )
       Implicit None
       Class ( SPE_Energy_Data ), Intent(in) :: SE
       Integer(KIND=ikind)                   :: num
     End Function get_Number
!
     Module Pure Function get_E ( SE ) Result ( array )
       Implicit None
       Class ( SPE_Energy_Data ),       Intent(in) :: SE
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_E
!
  End Interface
!
End Module spe_energy_data_mod
