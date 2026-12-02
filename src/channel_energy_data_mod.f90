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
!
     Private
!
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: E, Elow, Ehigh, Rlow, Rhigh
!
  Contains
!
    Procedure, Public  :: Read_Channel_Energies
    Procedure, Public  :: get_Number
!
    Procedure, Private ::              get_E_array,     get_E_element
    Generic,   Public  :: get_E     => get_E_array,     get_E_element
    Procedure, Private ::              get_Elow_array,  get_Elow_element
    Generic,   Public  :: get_Elow  => get_Elow_array,  get_Elow_element
    Procedure, Private ::              get_Ehigh_array, get_Ehigh_element
    Generic,   Public  :: get_Ehigh => get_Ehigh_array, get_Ehigh_element
    Procedure, Private ::              get_Rlow_array,  get_Rlow_element
    Generic,   Public  :: get_Rlow  => get_Rlow_array,  get_Rlow_element
    Procedure, Private ::              get_Rhigh_array, get_Rhigh_element
    Generic,   Public  :: get_Rhigh => get_Rhigh_array, get_Rhigh_element
  End Type Channel_Energy_Data
!
  Interface
!
     Module Function Read_Channel_Energies ( CE, FILE ) Result ( Success )
       Implicit None
       Class ( Channel_Energy_Data ), Intent(out) :: CE
       Character(LEN=*),              Intent(in)  :: FILE
       Logical                                    :: Success
     End Function Read_Channel_Energies
!
     Module Pure Function get_Number ( CE ) Result ( num )
       Implicit None
       Class ( Channel_Energy_Data ), Intent(in) :: CE
       Integer(KIND=ikind)                       :: num
     End Function get_Number
!
     Module Pure Function get_E_array ( CE ) Result ( array )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_E_array
!
     Module Pure Function get_E_element ( CE, index ) Result ( element )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Integer(KIND=ikind),             Intent(in) :: index
       Real(KIND=rkind)                            :: element
     End Function get_E_element
!
     Module Pure Function get_Elow_array ( CE ) Result ( array )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Elow_array
!
     Module Pure Function get_Elow_element ( CE, index ) Result ( element )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Integer(KIND=ikind),             Intent(in) :: index
       Real(KIND=rkind)                            :: element
     End Function get_Elow_element
!
     Module Pure Function get_Ehigh_array ( CE ) Result ( array )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Ehigh_array
!
     Module Pure Function get_Ehigh_element ( CE, index ) Result ( element )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Integer(KIND=ikind),             Intent(in) :: index
       Real(KIND=rkind)                            :: element
     End Function get_Ehigh_element
!
     Module Pure Function get_Rlow_array ( CE ) Result ( array )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Rlow_array
!
     Module Pure Function get_Rlow_element ( CE, index ) Result ( element )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Integer(KIND=ikind),             Intent(in) :: index
       Real(KIND=rkind)                            :: element
     End Function get_Rlow_element
!
     Module Pure Function get_Rhigh_array ( CE ) Result ( array )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Real(KIND=rkind), Allocatable, Dimension(:) :: array
     End Function get_Rhigh_array
!
     Module Pure Function get_Rhigh_element ( CE, index ) Result ( element )
       Implicit None
       Class ( Channel_Energy_Data ),   Intent(in) :: CE
       Integer(KIND=ikind),             Intent(in) :: index
       Real(KIND=rkind)                            :: element
     End Function get_Rhigh_element
!
  End Interface
!
End Module channel_energy_data_mod
