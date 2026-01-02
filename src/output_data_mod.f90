Module output_data_mod
!
  Use kind_parameters_mod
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
     Integer(KIND=ikind)                         :: Number
     Real(KIND=rkind), Allocatable, Dimension(:) :: F_OLTARIS, E_OLTARIS
     Character(LEN=1024)                         :: FILE
  Contains
     Procedure, Private :: Interpolation
     Procedure          :: Interpolate_Output, Write_Output
  End Type Output_Data
!
  Interface
!
     Module Subroutine Interpolate_Output ( OD, Max_History, P, CE, F, SE )
       Use channel_energy_data_mod
       Use spe_energy_data_mod
       Implicit None
       Class ( Output_Data ),                         Intent(inout) :: OD
       Integer(KIND=ikind),                           Intent(in)    :: Max_History
       Real(KIND=rkind),                              Intent(in)    :: P
       Type ( Channel_Energy_Data ),                  Intent(in)    :: CE
       Real(KIND=rkind),              Dimension(:,:), Intent(in)    :: F
       Type ( SPE_Energy_Data ),                      Intent(in)    :: SE
     End Subroutine  Interpolate_Output
!
     Module Subroutine Write_Output ( OD )
       Use spe_energy_data_mod
       Implicit None
       Class ( Output_Data ), Intent(inout) :: OD
     End Subroutine Write_Output
!
     Module Subroutine Interpolation ( OD, CE, F, SE )
       Use channel_energy_data_mod
       Use spe_energy_data_mod
       Implicit None
       Class ( Output_Data ),          Intent(inout) :: OD
       Type ( Channel_Energy_Data ),   Intent(in)    :: CE
       Type ( SPE_Energy_Data ),       Intent(in)    :: SE
       Real(KIND=rkind), Dimension(:), Intent(in)    :: F
     End Subroutine Interpolation
!
  End Interface
!
End Module output_data_mod
