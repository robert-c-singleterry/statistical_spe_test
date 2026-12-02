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
!
     Private
!
     Integer(KIND=ikind)                           :: Number_Per_Episode, Number_Channels
     Real(KIND=rkind), Allocatable, Dimension(:,:) :: Fluence
!
  Contains
!
     Procedure, Public  :: Allocate_Fluence_Data
     Procedure, Public  :: Deallocate_Fluence_Data
!
     Procedure, Public  :: set_Fluence
!
     Procedure, Public  :: get_Number_Per_Episode
     Procedure, Public  :: get_Number_Channels
     Procedure, Private ::                get_Fluence_array, get_Fluence_element
     Generic,   Public  :: get_Fluence => get_Fluence_array, get_Fluence_element
     Procedure, Public  :: get_Fluence_by_channel_number
     Procedure, Public  :: get_Fluence_by_episode
!
  End Type Fluence_Data
!
  Interface
!
     Module Function Allocate_Fluence_Data ( FD, NumEnergyChannels, NumPerEpisode ) Result ( Success )
       Implicit None
       Class ( Fluence_Data ), Intent(inout) :: FD
       Integer(KIND=ikind),    Intent(in)    :: NumEnergyChannels, NumPerEpisode
       Logical                               :: Success
     End Function Allocate_Fluence_Data
!
     Module Function Deallocate_Fluence_Data ( FD ) Result ( Success )
       Implicit None
       Class ( Fluence_Data ), Intent(inout) :: FD
       Logical                               :: Success
     End Function Deallocate_Fluence_Data
!
     Module Function set_Fluence ( FD, idx1, idx2, val ) Result ( Success )
       Implicit None
       Class ( Fluence_Data ), Intent(inout) :: FD
       Integer(KIND=ikind),    Intent(in)    :: idx1, idx2
       Real(KIND=rkind),       Intent(in)    :: val
       Logical                               :: Success
     End Function set_Fluence
!
     Module Pure Function get_Number_Per_Episode ( FD ) Result ( num )
       Implicit None
       Class ( Fluence_Data ), Intent(in) :: FD
       Integer(KIND=ikind)                :: num
     End Function get_Number_Per_Episode
!
     Module Pure Function get_Number_Channels ( FD ) Result ( num )
       Implicit None
       Class ( Fluence_Data ), Intent(in) :: FD
       Integer(KIND=ikind)                :: num
     End Function get_Number_Channels
!
     Module Pure Function get_Fluence_array ( FD ) Result ( array )
       Implicit None
       Class ( Fluence_Data ),            Intent(in) :: FD
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_Fluence_array
!
     Module Pure Function get_Fluence_by_channel_number ( FD, idx ) Result ( array )
       Implicit None
       Class ( Fluence_Data ),          Intent(in) :: FD
       Integer(KIND=ikind),             Intent(in) :: idx
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Fluence_by_channel_number
!
     Module Pure Function get_Fluence_by_episode ( FD, idx ) Result ( array )
       Implicit None
       Class ( Fluence_Data ),          Intent(in) :: FD
       Integer(KIND=ikind),             Intent(in) :: idx
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Fluence_by_episode
!
     Module Pure Function get_Fluence_element ( FD, idx1, idx2 ) Result ( element )
       Implicit None
       Class ( Fluence_Data ), Intent(in) :: FD
       Integer(KIND=ikind),    Intent(in) :: idx1, idx2
       Real(KIND=rkind)                   :: element
     End Function get_Fluence_element
!
  End Interface
!
End Module fluence_data_mod
