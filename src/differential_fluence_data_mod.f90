Module differential_fluence_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains Subroutines to determine differential fluences for Small, ESP, and Normal GLE's
!****************************************************************************************************
!
  Implicit None
!
  Private
  Public :: Differential_Fluence_Data
!
  Type Differential_Fluence_Data
  Contains
    Procedure, Private :: Differential_Fluence
    Procedure          :: Differential_SML_Fluence, Differential_ESP_Fluence, Differential_NRM_Fluence
  End Type Differential_Fluence_Data
!
  Interface
!
     Module Function Differential_Fluence ( DF, J0, Gamma1, Gamma2, R0, R1, E1, R2, E2 ) Result ( ans )
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Real(KIND=rkind),                    Intent(in)    :: J0, Gamma1, Gamma2, R0, R1, R2, E1, E2     
       Real(KIND=rkind)                                   :: ans
     End Function Differential_Fluence
!
     Module Subroutine Differential_SML_Fluence ( DF, name, CE )
       Use channel_energy_data_mod
       Use small_gle_data_mod
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Type ( Small_GLE_Data ),             Intent(inout) :: name
       Type ( Channel_Energy_Data ),        Intent(in)    :: CE
     End Subroutine Differential_SML_Fluence
!
     Module Subroutine Differential_ESP_Fluence ( DF, name, CE )
       Use channel_energy_data_mod
       Use esp_gle_data_mod
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Type ( ESP_GLE_Data ),               Intent(inout) :: name
       Type ( Channel_Energy_Data ),        Intent(in)    :: CE
     End Subroutine Differential_ESP_Fluence
!
     Module Subroutine Differential_NRM_Fluence ( DF, name, CE )
       Use channel_energy_data_mod
       Use normal_gle_data_mod
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Type ( Normal_GLE_Data ),            Intent(inout) :: name
       Type ( Channel_Energy_Data ),        Intent(in)    :: CE
     End Subroutine Differential_NRM_Fluence
!
  End Interface
!
End Module differential_fluence_data_mod
