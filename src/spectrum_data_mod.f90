Module spectrum_data_mod
!
  Use kind_parameters_mod
!
!****************************************************************************************************
! Contains Data and Subroutines for drawing spectral parameters for GLE's (Equations 8a-d, 10a-d)
!****************************************************************************************************
!	
  Implicit None
!
  Private
  Public :: Spectrum_Data
!
  Type Spectrum_Data
     Integer(KIND=ikind)                         :: Number_Per_Episode
     Real(KIND=rkind), Allocatable, Dimension(:) :: J0, Gamma1, Gamma2, R0
  End Type Spectrum_Data
!
End Module spectrum_data_mod
