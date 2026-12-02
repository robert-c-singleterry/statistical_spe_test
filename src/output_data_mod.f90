Module output_data_mod
!
  Use kind_parameters_mod
  Use channel_energy_data_mod
  Use spe_energy_data_mod
!
!****************************************************************************************************
! Contains Subroutines for interpolating and writing Fluences when using reference Author's method
! This Module will write the OLTARIS-Interpolated fluence at a particular CI
!****************************************************************************************************
!	
  Implicit None
!
  Private
  Public :: Output_Data
!
  Type Output_Data
!
     Private
!
     Integer(KIND=ikind)                           :: Number_OLTARIS, Number_Intervals
     Real(KIND=rkind), Allocatable, Dimension(:,:) :: F_OLTARIS, E_OLTARIS
     Character(LEN=1024)                           :: FILE
!
  Contains
!
     Procedure, Public  :: Allocate_EF_OLTARIS
     Procedure, Public  :: Deallocate_EF_OLTARIS
!
     Procedure, Public  :: Write_Output
     Procedure, Public  :: Interpolate_Output
!
     Procedure, Private ::                  get_E_OLTARIS_array, get_E_OLTARIS_interval, get_E_OLTARIS_element
     Generic,   Public  :: get_E_OLTARIS => get_E_OLTARIS_array, get_E_OLTARIS_interval, get_E_OLTARIS_element
     Procedure, Private ::                  get_F_OLTARIS_array, get_F_OLTARIS_interval, get_F_OLTARIS_element
     Generic,   Public  :: get_F_OLTARIS => get_F_OLTARIS_array, get_F_OLTARIS_interval, get_F_OLTARIS_element
!
  End Type Output_Data
!
  Interface
!
     Module Function Allocate_EF_OLTARIS ( OD, idx1, idx2 ) Result ( Success )
       Implicit None
       Class ( Output_Data ), Intent(out) :: OD
       Integer(KIND=ikind),   Intent(in)  :: idx1, idx2
       Logical                            :: Success
     End Function Allocate_EF_OLTARIS
!
     Module Function Deallocate_EF_OLTARIS ( OD ) Result ( Success )
       Implicit None
       Class ( Output_Data ), Intent(inout) :: OD
       Logical                              :: Success
     End Function Deallocate_EF_OLTARIS
!
     Module Function Write_Output ( OD, CI, Active_Years, Quite_Years ) Result ( Success )
       Implicit None
       Class ( Output_Data ),          Intent(inout) :: OD
       Real(KIND=rkind), Dimension(:), Intent(in)    :: CI
       Integer(KIND=ikind),            Intent(in)    :: Active_Years, Quite_Years
       Logical                                       :: Success
     End Function Write_Output
!
     Module Function Interpolate_Output ( OD, Max_History, CI, E, F, I ) Result ( Success )
       Implicit None
       Class ( Output_Data ),            Intent(inout) :: OD
       Integer(KIND=ikind),              Intent(in)    :: Max_History
       Real(KIND=rkind), Dimension(:  ), Intent(in)    :: CI
       Real(KIND=rkind), Dimension(:  ), Intent(in)    :: E, I
       Real(KIND=rkind), Dimension(:,:), Intent(in)    :: F
       Logical                                         :: Success
     End Function Interpolate_Output
!
     Module Pure Function get_E_OLTARIS_array ( OD ) Result ( array )
       Implicit None
       Class ( Output_Data ),             Intent(in) :: OD
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_E_OLTARIS_array
!
     Module Pure Function get_F_OLTARIS_array ( OD ) Result ( array )
       Implicit None
       Class ( Output_Data ),             Intent(in) :: OD
       Real(KIND=rkind), Allocatable, Dimension(:,:) :: array
     End Function get_F_OLTARIS_array
!
     Module Pure Function get_E_OLTARIS_interval ( OD, interval ) Result ( array )
       Implicit None
       Class ( Output_Data ),             Intent(in) :: OD
       Integer(KIND=ikind),               Intent(in) :: interval
       Real(KIND=rkind), Allocatable, Dimension(:  ) :: array
     End Function get_E_OLTARIS_interval
!
     Module Pure Function get_F_OLTARIS_interval ( OD, interval ) Result ( array )
       Implicit None
       Class ( Output_Data ),             Intent(in) :: OD
       Integer(KIND=ikind),               Intent(in) :: interval
       Real(KIND=rkind), Allocatable, Dimension(:  ) :: array
     End Function get_F_OLTARIS_interval
!
     Module Pure Function get_E_OLTARIS_element ( OD, oltaris, interval ) Result ( element )
       Implicit None
       Class ( Output_Data ), Intent(in) :: OD
       Integer(KIND=ikind),   Intent(in) :: oltaris, interval
       Real(KIND=rkind)                  :: element
     End Function get_E_OLTARIS_element
!
     Module Pure Function get_F_OLTARIS_element ( OD, oltaris, interval ) Result ( element )
       Implicit None
       Class ( Output_Data ), Intent(in) :: OD
       Integer(KIND=ikind),   Intent(in) :: oltaris, interval
       Real(KIND=rkind)                  :: element
     End Function get_F_OLTARIS_element
!
  End Interface
!
End Module output_data_mod
