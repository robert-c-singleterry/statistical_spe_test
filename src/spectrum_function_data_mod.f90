Module spectrum_function_data_mod
!
  Use kind_parameters_mod
  Use box_muller_data_mod
  Use normal_gle_data_mod
  Use esp_gle_data_mod
  Use small_gle_data_mod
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
     Private
  Contains
     Procedure, Private :: J0_Small, R0_Small, Gamma1_Small, Gamma2_Small
     Procedure, Private :: J0_GLE,   R0_GLE,   Gamma1_GLE,   Gamma2_GLE
     Procedure, Private ::                             Draw_SML_Spectral_Parameters, Draw_ESP_Spectral_Parameters, Draw_NRM_Spectral_Parameters
     Generic,   Public  :: Draw_Spectral_Parameters => Draw_SML_Spectral_Parameters, Draw_ESP_Spectral_Parameters, Draw_NRM_Spectral_Parameters
  End Type Spectrum_Function_Data
!
  Interface
!
     Module Function Draw_SML_Spectral_Parameters ( SF, name, RND_debug, BMD_debug ) Result ( Success )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Small_GLE_Data ),          Intent(inout) :: name
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Logical                                         :: Success
     End Function Draw_SML_Spectral_Parameters
!
     Module Function Draw_ESP_Spectral_Parameters ( SF, name, RND_debug, BMD_debug ) Result ( Success )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( ESP_GLE_Data ),            Intent(inout) :: name
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Logical                                         :: Success
     End Function Draw_ESP_Spectral_Parameters
!
     Module Function Draw_NRM_Spectral_Parameters ( SF, name, RND_debug, BMD_debug ) Result ( Success )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Type ( Normal_GLE_Data ),         Intent(inout) :: name
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Logical                                         :: Success
     End Function Draw_NRM_Spectral_Parameters
!
     Module Function J0_GLE ( SF, RND_debug, BMD_debug ) Result ( J0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: J0
     End Function J0_GLE
!
     Module Function R0_GLE ( SF, J0, RND_debug, BMD_debug ) Result ( R0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Real(KIND=rkind),                 Intent(in)    :: J0
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: R0
     End Function R0_GLE
!
     Module Function Gamma1_GLE ( SF, J0, R0, RND_debug, BMD_debug ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Real(KIND=rkind),                 Intent(in)    :: J0, R0
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma1_GLE
!
     Module Function Gamma2_GLE ( SF, RND_debug, BMD_debug ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma2_GLE
!
     Module Function J0_Small ( SF, RND_debug, BMD_debug ) Result ( J0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: J0
     End Function J0_Small
!
     Module Function R0_Small ( SF, J0, RND_debug, BMD_debug ) Result ( R0 )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Real(KIND=rkind),                 Intent(in)    :: J0
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: R0
     End Function R0_Small
!
     Module Function Gamma1_Small ( SF, J0, R0, RND_debug, BMD_debug ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Real(KIND=rkind),                 Intent(in)    :: J0, R0
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma1_Small
!
     Module Function Gamma2_Small ( SF, RND_debug, BMD_debug ) Result ( Gamma )
       Implicit None
       Class ( Spectrum_Function_Data ), Intent(inout) :: SF
       Logical, Optional,                Intent(in)    :: RND_debug, BMD_debug
       Real(KIND=rkind)                                :: Gamma
     End Function Gamma2_Small
!
  End Interface
!
End Module spectrum_function_data_mod
