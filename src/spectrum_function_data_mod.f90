Module spectrum_function_data_mod
!
  Use kind_parameters_mod
  Use random_number_data_mod
!
!****************************************************************************************************
! Contains Subroutines for drawing spectral parameters for GLE's (Equations 8a-d, 10a-d)
!****************************************************************************************************
!	
  Implicit None
!
  Private
  Public :: Spectrum_Function_Data
!
  Type Spectrum_Function_Data
  Contains
     Procedure, Private :: J0_Small, R0_Small, Gamma1_Small, Gamma2_Small
     Procedure, Private :: J0_GLE,   R0_GLE,   Gamma1_GLE,   Gamma2_GLE
     Procedure          :: Draw_SML_Spectral_Parameters
     Procedure          :: Draw_ESP_Spectral_Parameters
     Procedure          :: Draw_NRM_Spectral_Parameters
  End Type Spectrum_Function_Data
!
  Interface
!
     Module Subroutine Draw_SML_Spectral_Parameters ( SF, RND, name )
       Use small_gle_data_mod
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Type ( Small_GLE_Data ),          Intent(inout) :: name
     End Subroutine Draw_SML_Spectral_Parameters
!
     Module Subroutine Draw_ESP_Spectral_Parameters ( SF, RND, name )
       Use esp_gle_data_mod
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Type ( ESP_GLE_Data ),            Intent(inout) :: name
     End Subroutine Draw_ESP_Spectral_Parameters
!
     Module Subroutine Draw_NRM_Spectral_Parameters ( SF, RND, name )
       Use normal_gle_data_mod
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Type ( Normal_GLE_Data ),         Intent(inout) :: name
     End Subroutine Draw_NRM_Spectral_Parameters
!
     Module Function J0_GLE ( SF, RND ) Result ( J0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind)                                :: J0
     End Function J0_GLE
!
     Module Function R0_GLE ( SF, RND, J0 ) Result ( R0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind),                 Intent(in)    :: J0
       Real(KIND=rkind)                                :: R0
     End Function R0_GLE
!
     Module Function Gamma1_GLE ( SF, RND, J0, R0 ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind),                 Intent(in)    :: J0, R0
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma1_GLE
!
     Module Function Gamma2_GLE ( SF, RND ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma2_GLE
!
     Module Function J0_Small ( SF, RND ) Result ( J0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind)                                :: J0
     End Function J0_Small
!
     Module Function R0_Small ( SF, RND, J0 ) Result ( R0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind),                 Intent(in)    :: J0
       Real(KIND=rkind)                                :: R0
     End Function R0_Small
!
     Module Function Gamma1_Small ( SF, RND, J0, R0 ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind),                 Intent(in)    :: J0, R0
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma1_Small
!
     Module Function Gamma2_Small ( SF, RND ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Random_Number_Data ),      Intent(inout) :: RND
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma2_Small
!
  End Interface
!
End Module spectrum_function_data_mod
