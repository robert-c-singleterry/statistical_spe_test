Module fluence_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains datatype for differential fluences
! Number_Per_Episode - Number of events per episode
! Number_Channels    - Number of Energy Channels in channel_energies.dat
! Fluence            - Differential Fluence (cm^-2*MeV^-1)
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: Fluence_Data
!
  Type Fluence_Data
     Integer(KIND=ikind)                           :: Number_Per_Episode, Number_Channels
     Real(KIND=rkind), Allocatable, Dimension(:,:) :: Fluence
  End Type Fluence_Data
!
End Module fluence_data_mod
