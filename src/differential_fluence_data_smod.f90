Submodule ( differential_fluence_data_mod ) differential_fluence_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
    Do i = 1, name%FD%Number_Per_Episode
       Do j = 1, name%FD%Number_Channels
          name%FD%Fluence(j,i) = DF%Differential_Fluence ( name%SD%J0(i), name%SD%Gamma1(i), name%SD%Gamma2(i), name%SD%R0(i), CE%Rlow(j), CE%Elow(j), CE%Rhigh(j), CE%Ehigh(j) )
       End Do
    End Do
  End Procedure Differential_SML_Fluence
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
    Do i = 1, name%FD%Number_Per_Episode
       Do j = 1, name%FD%Number_Channels
          name%FD%Fluence(j,i) = DF%Differential_Fluence ( name%SD%J0(i), name%SD%Gamma1(i), name%SD%Gamma2(i), name%SD%R0(i), CE%Rlow(j), CE%Elow(j), CE%Rhigh(j), CE%Ehigh(j) )
       End Do
    End Do
  End Procedure Differential_ESP_Fluence
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
    Do i = 1, name%FD%Number_Per_Episode
       Do j = 1, name%FD%Number_Channels
          name%FD%Fluence(j,i) = DF%Differential_Fluence ( name%SD%J0(i), name%SD%Gamma1(i), name%SD%Gamma2(i), name%SD%R0(i), CE%Rlow(j), CE%Elow(j), CE%Rhigh(j), CE%Ehigh(j) )
       End Do
    End Do
  End Procedure Differential_NRM_Fluence
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Function to calculate the Differential Fluence
! Equation 5 in Analysis Reference paper 
!****************************************************************************************************
!
  Module Procedure Differential_Fluence
    Use band_function_data_mod
    Type ( Band_Function_Data ) :: BF
    Call BF%set_Parameters ( J0, Gamma1, Gamma2, R0 )
    ans = ( BF%Band_Function ( R1 ) - BF%Band_Function ( R2 ) ) / ( E2 - E1 )
  End Procedure Differential_Fluence
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule differential_fluence_data_smod
