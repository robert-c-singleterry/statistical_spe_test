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
!
     Private
!
  Contains
!
     Procedure, Private ::                             Differential_SML_Fluence, Differential_ESP_Fluence, Differential_NRM_Fluence
     Generic,   Public  :: set_Differential_Fluence => Differential_SML_Fluence, Differential_ESP_Fluence, Differential_NRM_Fluence
!
  End Type Differential_Fluence_Data
!
  Interface
!
     Module Function Differential_SML_Fluence ( DF, name, CE ) Result ( Success )
       Use channel_energy_data_mod
       Use small_gle_data_mod
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Type ( Small_GLE_Data ),             Intent(inout) :: name
       Type ( Channel_Energy_Data ),        Intent(in)    :: CE
       Logical                                            :: Success
     End Function Differential_SML_Fluence
!
     Module Function Differential_ESP_Fluence ( DF, name, CE ) Result ( Success )
       Use channel_energy_data_mod
       Use esp_gle_data_mod
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Type ( ESP_GLE_Data ),               Intent(inout) :: name
       Type ( Channel_Energy_Data ),        Intent(in)    :: CE
       Logical                                            :: Success
     End Function Differential_ESP_Fluence
!
     Module Function Differential_NRM_Fluence ( DF, name, CE ) Result ( Success )
       Use channel_energy_data_mod
       Use normal_gle_data_mod
       Implicit None
       Class ( Differential_Fluence_Data ), Intent(inout) :: DF
       Type ( Normal_GLE_Data ),            Intent(inout) :: name
       Type ( Channel_Energy_Data ),        Intent(in)    :: CE
       Logical                                            :: Success
     End Function Differential_NRM_Fluence
!
  End Interface
!
End Module differential_fluence_data_mod
