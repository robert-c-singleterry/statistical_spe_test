Module statistical_spe_data_mod
!
  Use kind_parameters_mod
!
  Use poisson_distribution_data_mod
  Use log_distribution_data_mod
!
  Use channel_energy_data_mod
  Use confidence_interval_data_mod
  Use differential_fluence_data_mod
  Use esp_gle_data_mod
  Use normal_gle_data_mod
  Use output_data_mod
  Use small_gle_data_mod
  Use spe_energy_data_mod
  Use spectrum_function_data_mod
!
  Private
  Public Statistical_SPE_Data
!
  Type Statistical_SPE_Data
!
     Private
!
     Integer(KIND=ikind)                              :: Active_Years, Quite_Years, Max_History
     Integer(KIND=ikind)                              :: Number_GLE_Episodes
     Integer(KIND=ikind)                              :: Total_GLE_Events_Per_Episode
!
     Integer(KIND=ikind), Allocatable, Dimension(:  ) :: Number_GLE_Events_Per_Episode
!
     Real(KIND=rkind)                                 :: lambda
     Real(KIND=rkind),    Allocatable, Dimension(:,:) :: Fluence
!
     Type ( Poisson_Distribution_Data )               :: PD
     Type ( Log_Distribution_Data )                   :: LD
!
     Type ( Channel_Energy_Data )                     :: CE
     Type ( SPE_Energy_Data )                         :: SE
     Type ( Confidence_Interval_Data )                :: CI
!
     Type ( Small_GLE_Data )                          :: SML
     Type ( ESP_GLE_Data )                            :: ESP
     Type ( Normal_GLE_Data )                         :: NRM
!
     Type ( Spectrum_Function_Data )                  :: SF
     Type ( Differential_Fluence_Data )               :: DF
!
     Type ( Output_Data )                             :: OD
!
  Contains
!
     Procedure, Public  :: Statistical_SPE
!
     Procedure, Private :: Set_Lambda
     Procedure, Private :: Read_Data
     Procedure, Private :: Number_Episodes
     Procedure, Private :: Number_Kind_Per_Episodes
     Procedure, Private :: Episode_Type_Allocate
     Procedure, Private :: Draw_SPEs
     Procedure, Private :: Episode_Type_Deallocate
!
     Procedure, Private :: Write_Data
!
  End Type Statistical_SPE_Data
!
  Interface
!
     Module Function Statistical_SPE ( SSD, ta, tq, Max_History, CEFILE, SEFILE, CIFILE ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(out)   :: SSD
       Integer(KIND=ikind),            Intent(in)    :: ta, tq, Max_History
       Character(LEN=*),               Intent(in)    :: CEFILE, SEFILE, CIFILE
       Logical                                       :: Success
     End Function Statistical_SPE
!
     Module Function Set_Lambda ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Set_Lambda
!
     Module Function Read_Data ( SSD, CEFILE, SEFILE, CIFILE ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Character(LEN=*),               Intent(in)    :: CEFILE, SEFILE, CIFILE
       Logical                                       :: Success
     End Function Read_Data
!
     Module Function Number_Episodes ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Number_Episodes
!
     Module Function Number_Kind_Per_Episodes ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Number_Kind_Per_Episodes
!
     Module Function Episode_Type_Allocate ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Episode_Type_Allocate
!
     Module Function Draw_SPEs ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Draw_SPEs
!
     Module Function Episode_Type_Deallocate ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Episode_Type_Deallocate
!
     Module Function Write_Data ( SSD ) Result ( Success )
       Implicit None
       Class ( Statistical_SPE_Data ), Intent(inout) :: SSD
       Logical                                       :: Success
     End Function Write_Data
!
  End Interface
!
End Module statistical_spe_data_mod
