Submodule ( differential_fluence_data_mod ) differential_fluence_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to generate the small differential fluence
!****************************************************************************************************
!
  Module Procedure Differential_SML_Fluence
!
!****************************************************************************************************
! Local
!   i - Used for iteration
!   j - Used for iteration
!****************************************************************************************************
!	
     Integer(KIND=ikind) :: i, j
     Success = .false.
     Do i = 1, name%get_FD_Number_Per_Episode()
        Do j = 1, name%get_FD_Number_Channels()
           If ( .not. name%set_FD_Fluence ( j, i, Differential_Fluence(name%get_SD_J0(i),name%get_SD_Gamma1(i),name%get_SD_Gamma2(i),name%get_SD_R0(i),CE%get_Rlow(j),CE%get_Elow(j),CE%get_Rhigh(j),CE%get_Ehigh(j)) ) ) Then
           Else
              Error Stop "Differential_SML_Fluence: set_FD_Fluence failed"
           End If
        End Do
     End Do
     Success = .true.
  End Procedure Differential_SML_Fluence
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to generate the ESP differential fluence
!****************************************************************************************************
!
  Module Procedure Differential_ESP_Fluence
!
!****************************************************************************************************
! Local 
!   i - Used for iteration
!   j - Used for iteration
!****************************************************************************************************
!
     Integer(KIND=ikind) :: i, j
     Success = .false.
     Do i = 1, name%get_FD_Number_Per_Episode()
        Do j = 1, name%get_FD_Number_Channels()
           If ( .not. name%set_FD_Fluence ( j, i, Differential_Fluence(name%get_SD_J0(i),name%get_SD_Gamma1(i),name%get_SD_Gamma2(i),name%get_SD_R0(i),CE%get_Rlow(j),CE%get_Elow(j),CE%get_Rhigh(j),CE%get_Ehigh(j)) ) ) Then
           Else
              Error Stop "Differential_ESP_Fluence: set_FD_Fluence failed"
           End If
        End Do
     End Do
     Success = .true.
  End Procedure Differential_ESP_Fluence
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to generate the Normal differential fluence data
!****************************************************************************************************
!
  Module Procedure Differential_NRM_Fluence
!
!****************************************************************************************************
! Local
!   i - Used for iteration
!   j - Used for iteration
!****************************************************************************************************
!
     Integer(KIND=ikind) :: i, j
     Success = .false.
     Do i = 1, name%get_FD_Number_Per_Episode()
        Do j = 1, name%get_FD_Number_Channels()
           If ( .not. name%set_FD_Fluence ( j, i, Differential_Fluence(name%get_SD_J0(i),name%get_SD_Gamma1(i),name%get_SD_Gamma2(i),name%get_SD_R0(i),CE%get_Rlow(j),CE%get_Elow(j),CE%get_Rhigh(j),CE%get_Ehigh(j)) ) ) Then
           Else
              Error Stop "Differential_NRM_Fluence: set_FD_Fluence failed"
           End If
        End Do
     End Do
     Success = .true.
  End Procedure Differential_NRM_Fluence
!
!====================================================================================================
!
!****************************************************************************************************
! Function to calculate the Differential Fluence
! Equation 5 in Analysis Reference paper 
!****************************************************************************************************
!
  Function Differential_Fluence ( J0, Gamma1, Gamma2, R0, R1, E1, R2, E2 ) Result ( ans )
!
    Use band_function_data_mod
!
    Real(KIND=rkind), Intent(in) :: J0, Gamma1, Gamma2, R0, R1, R2, E1, E2     
    Real(KIND=rkind)             :: ans
!
    Type ( Band_Function_Data )  :: BF
!
    Call BF%set_Parameters ( J0, Gamma1, Gamma2, R0 )
    ans = ( BF%Band_Function ( R1 ) - BF%Band_Function ( R2 ) ) / ( E2 - E1 )
!
  End Function Differential_Fluence
!
!====================================================================================================
!
End Submodule differential_fluence_data_smod
