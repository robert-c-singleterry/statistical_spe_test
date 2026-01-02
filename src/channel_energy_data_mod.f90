Module channel_energy_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains Subroutine for reading in channel_energies.dat and channel energy datatype
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: Channel_Energy_Data
!
!****************************************************************************************************
! Type to hold all Channel Energy Data
! Number - Amount of energy channels in channel_energy.dat
! E      - Energy (MeV)
! Elow   - Low energy channel index (MeV)
! Ehigh  - High energy channel index (MeV)
! Rlow   - Rigidity of low energy channel (GV)
! Rhigh  - Rigidity of high energy channel (GV)
!****************************************************************************************************
!
  Type Channel_Energy_Data
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: E, Elow, Ehigh, Rlow, Rhigh
     Character(LEN=1024)                         :: FILE
  Contains
    Procedure :: Read_Channel_Energies
  End Type Channel_Energy_Data
!
  Interface
     Module Subroutine Read_Channel_Energies ( CE )
       Implicit None
       Class ( Channel_Energy_Data ), Intent(out) :: CE
     End Subroutine Read_Channel_Energies
  End Interface
!
End Module channel_energy_data_mod
