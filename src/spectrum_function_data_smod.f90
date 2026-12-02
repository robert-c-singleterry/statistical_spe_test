Submodule ( spectrum_function_data_mod ) spectrum_function_data_smod
!
  Use kind_parameters_mod
!	
  Implicit None
!
Contains
!
!****************************************************************************************************
!   Restrictions on spectral parameters:
!       1) Gamma1 < Gamma2
!       2) Gamma1 may be negative if Rz = -Gamma1*R0 < 0.137 GV
!       3) J0 > 0.0
!       4) R0 > 0.0
!****************************************************************************************************
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to draw the small GLE spectral parameters (Equations 10a-d)
! Satisfies : For each small GLE, draw the spectral parameters according to equations (10a)–(10d).
!             If the resulting spectra is unphysical, draw the parameters again.
!****************************************************************************************************
!
  Module Procedure Draw_SML_Spectral_Parameters
!
     Integer(KIND=ikind) :: i
!
     Success = .false.
!
     Do i = 1, name%get_SD_Number_Per_Episode()
! Initial J0
        If ( .not. name%set_SD_J0(i,-1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: initial set_SD_J0 failed'
           Return
        End If
! J0
        Do While ( name%get_SD_J0(i) .le. 0.0_rkind )
           If ( .not. name%set_SD_J0(i,SF%J0_Small()) ) Then
              Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: loop set_SD_J0 failed'
              Return
           End If
        End Do
! Initial R0
        If ( .not. name%set_SD_R0(i,-1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: initial set_SD_R0 failed'
           Return
        End If
! R0
        Do While ( name%get_SD_R0(i) .le. 0.0_rkind )
           If ( .not. name%set_SD_R0(i,SF%R0_Small(name%get_SD_J0(i))) ) Then
              Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: loop set_SD_R0 failed'
              Return
           End If
        End Do
! Initial Gamma1/2
        If ( .not. name%set_SD_Gamma1(i,2.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: initial set_SD_Gamma1 failed'
           Return
        End If
        If ( .not. name%set_SD_Gamma2(i,1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: initial set_SD_Gamma2 failed'
           Return
        End If
! Gamma1/2
        Do While ( name%get_SD_Gamma1(i) .gt. name%get_SD_Gamma2(i) )
           If ( .not. name%set_SD_Gamma1(i,SF%Gamma1_Small(name%get_SD_J0(i),name%get_SD_R0(i)) ) ) Then
              Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: loop set_SD_Gamma1 failed'
              Return
           End If
           If ( .not. name%set_SD_Gamma2(i,SF%Gamma2_Small()) ) Then
              Write ( *, '(a)' ) 'Draw_SML_Spectral_Parameters: loop set_SD_Gamma2 failed'
              Return
           End If
        End Do
!
     End Do
!
     Success = .true.
!
  End Procedure Draw_SML_Spectral_Parameters
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to draw the ESP GLE spectral parameters (Equations 8a-d)
! Satisfies: For each normal GLE and ESP component, draw the spectral parameters according to 
!            equations (8a)–(8d). If the resulting spectra is unphysical, draw the parameters again.
!****************************************************************************************************
!
  Module Procedure Draw_ESP_Spectral_Parameters
!
     Integer(KIND=ikind) :: i
!
     Success = .false.
!
     Do i = 1, name%get_SD_Number_Per_Episode()
! Initial J0
        If ( .not. name%set_SD_J0(i,-1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: initial set_SD_J0 failed'
           Return
        End If
! J0
        Do While ( name%get_SD_J0(i) .le. 0.0_rkind )
           If ( .not. name%set_SD_J0(i,SF%J0_GLE()) ) Then
              Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: loop set_SD_J0 failed'
              Return
           End If
        End Do
! Initial R0
        If ( .not. name%set_SD_R0(i,-1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: initial set_SD_R0 failed'
           Return
        End If
! R0
        Do While ( name%get_SD_R0(i) .le. 0.0_rkind )
           If ( .not. name%set_SD_R0(i,SF%R0_GLE(name%get_SD_J0(i))) ) Then
              Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: loop set_SD_R0 failed'
              Return
           End If
        End Do
! Initial Gamma1/2
        If ( .not. name%set_SD_Gamma1(i,2.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: initial set_SD_Gamma1 failed'
           Return
        End If
        If ( .not. name%set_SD_Gamma2(i,1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: initial set_SD_Gamma2 failed'
           Return
        End If
! Gamma1/2
        Do While ( name%get_SD_Gamma1(i) .gt. name%get_SD_Gamma2(i) )
           If ( .not. name%set_SD_Gamma1(i,SF%Gamma1_GLE(name%get_SD_J0(i),name%get_SD_R0(i)) ) ) Then
              Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: loop set_SD_Gamma1 failed'
              Return
           End If
           If ( .not. name%set_SD_Gamma2(i,SF%Gamma2_GLE()) ) Then
              Write ( *, '(a)' ) 'Draw_ESP_Spectral_Parameters: loop set_SD_Gamma2 failed'
              Return
           End If
        End Do
!
     End Do
!
     Success = .true.
!
  End Procedure Draw_ESP_Spectral_Parameters
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to draw the Normal GLE spectral parameters (Equations 8a-d)
! Satisfies: For each normal GLE and ESP component, draw the spectral parameters according to 
!            equations (8a)–(8d). If the resulting spectra is unphysical, draw the parameters again.
!****************************************************************************************************
!
  Module Procedure Draw_NRM_Spectral_Parameters
!
     Integer(KIND=ikind) :: i
!
     Success = .false.
!
     Do i = 1, name%get_SD_Number_Per_Episode()
! Initial J0
        If ( .not. name%set_SD_J0(i,-1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: initial set_SD_J0 failed'
           Return
        End If
! J0
        Do While ( name%get_SD_J0(i) .le. 0.0_rkind )
           If ( .not. name%set_SD_J0(i,SF%J0_Small()) ) Then
              Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: loop set_SD_J0 failed'
              Return
           End If
        End Do
! Initial R0
        If ( .not. name%set_SD_R0(i,-1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: initial set_SD_R0 failed'
           Return
        End If
! R0
        Do While ( name%get_SD_R0(i) .le. 0.0_rkind )
           If ( .not. name%set_SD_R0(i,SF%R0_Small(name%get_SD_J0(i))) ) Then
              Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: loop set_SD_R0 failed'
              Return
           End If
        End Do
! Initial Gamma1/2
        If ( .not. name%set_SD_Gamma1(i,2.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: initial set_SD_Gamma1 failed'
           Return
        End If
        If ( .not. name%set_SD_Gamma2(i,1.0_rkind) ) Then
           Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: initial set_SD_Gamma2 failed'
           Return
        End If
! Gamma1/2
        Do While ( name%get_SD_Gamma1(i) .gt. name%get_SD_Gamma2(i) )
           If ( .not. name%set_SD_Gamma1(i,SF%Gamma1_Small(name%get_SD_J0(i),name%get_SD_R0(i)) ) ) Then
              Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: loop set_SD_Gamma1 failed'
              Return
           End If
           If ( .not. name%set_SD_Gamma2(i,SF%Gamma2_Small()) ) Then
              Write ( *, '(a)' ) 'Draw_NRM_Spectral_Parameters: loop set_SD_Gamma2 failed'
              Return
           End If
        End Do
!
     End Do
!
     Success = .true.
!
  End Procedure Draw_NRM_Spectral_Parameters
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw J0 parameter using normal distribution. Equation 8a in paper
!****************************************************************************************************
!
  Module Procedure J0_GLE
     Type ( Box_Muller_Data ), Save :: BMD
     J0 = 10.0_rkind ** BMD%Box_Muller ( 7.589_rkind, SQRT ( 1.540_rkind ), RND_debug, BMD_debug )
  End Procedure J0_GLE
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw R0 parameter using normal distribution. Equation 8b in paper
!****************************************************************************************************
!
  Module Procedure R0_GLE
     Type ( Box_Muller_Data ), Save :: BMD
     R0 = 10.0_rkind ** ( BMD%Box_Muller ( 0.0_rkind, SQRT(0.025_rkind), RND_debug, BMD_debug ) + 0.660_rkind - 0.175_rkind * LOG10(J0) )
  End Procedure R0_GLE
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw Gamma1 using normal distribution. Equation 8d in paper
! Gamma1 may be negative if Rz = -Gamma1*R0 < 0.137 GV
!****************************************************************************************************
!
  Module Procedure Gamma1_GLE
     Real(KIND=rkind)               :: Rz 
     Logical                        :: physical
     Type ( Box_Muller_Data ), Save :: BMD
     physical = .False.
     Do While ( .not. physical ) 
        Gamma = BMD%Box_Muller ( 0.0_rkind, SQRT(0.553_rkind), RND_debug, BMD_debug ) + 6.251_rkind - 0.611_rkind * LOG10(J0)
        Rz = -Gamma * R0
        If ( ( Gamma .lt. 0.0_rkind )  .and.  ( Rz .lt. 0.137_rkind ) ) Then
           physical = .true.
        Else If ( Gamma .gt. 0.0_rkind ) Then
           physical = .true.
        End If
     End Do
  End Procedure Gamma1_GLE
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw Gamma2 using normal distribution. Equation 8c in paper
!****************************************************************************************************
!
  Module Procedure Gamma2_GLE
     Type ( Box_Muller_Data ), Save :: BMD
     Gamma = -10.0_rkind
     Do While ( Gamma .le. 0.0_rkind )
        Gamma = BMD%Box_Muller ( 6.017_rkind, SQRT(1.023_rkind), RND_debug, BMD_debug )
     End Do
  End Procedure Gamma2_GLE
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw J0 parameter using normal distribution. Equation 10a in paper
!****************************************************************************************************
!
  Module Procedure J0_Small
     Type ( Box_Muller_Data ), Save :: BMD
     J0 = 10.0_rkind ** BMD%Box_Muller ( 7.397_rkind, SQRT(2.257_rkind), RND_debug, BMD_debug )
  End Procedure J0_Small
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw R0 parameter using normal distribution. Equation 10b in paper
!****************************************************************************************************
!
  Module Procedure R0_Small
     Type ( Box_Muller_Data ), Save :: BMD
     R0 = 10.0_rkind ** ( BMD%Box_Muller ( 0.0_rkind, SQRT(0.022_rkind), RND_debug, BMD_debug ) + 0.714_rkind - 0.195_rkind * LOG10(J0) )
  End Procedure R0_Small
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw Gamma1 using normal distribution. Equation 10d in paper
! Gamma1 may be negative if Rz = -Gamma1*R0 < 0.137 GV
!****************************************************************************************************
!
  Module Procedure Gamma1_Small
     Real(KIND=rkind)               :: Rz
     Logical                        :: physical 
     Type ( Box_Muller_Data ), Save :: BMD
     physical = .False.
     Do While ( .not. physical ) 
        Gamma = BMD%Box_Muller ( 0.0_rkind, SQRT(0.753_rkind), RND_debug, BMD_debug ) + 5.972_rkind - 0.582_rkind * LOG10(J0)
        Rz = -Gamma * R0
        If ( ( Gamma .lt. 0.0_rkind )  .and.  ( Rz .lt. 0.137_rkind ) ) Then
           physical = .true.
        Else If ( Gamma .gt. 0.0_rkind ) Then 
           physical = .true.
        End If
     End Do
  End Procedure Gamma1_Small
!
!====================================================================================================
!
!****************************************************************************************************
! Function to draw Gamma2 using normal distribution. Equation 10c in paper
!****************************************************************************************************
!
  Module Procedure Gamma2_Small
     Type ( Box_Muller_Data ) :: BMD
     Gamma = -10.0_rkind
     Do While ( Gamma .le. 0.0_rkind )
        Gamma = BMD%Box_Muller ( 6.374_rkind, SQRT(3.660_rkind), RND_debug, BMD_debug )
     End Do
  End Procedure Gamma2_Small
!
!====================================================================================================
!
End Submodule spectrum_function_data_smod
