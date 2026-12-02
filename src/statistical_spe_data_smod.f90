Submodule ( statistical_spe_data_mod ) statistical_spe_data_smod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Statistical_SPE
!
     Integer(KIND=ikind) :: history, channel
!
     Success = .false.
!
!****************************************************************************************************
! Set inputs into the SSD structure
!****************************************************************************************************
!
     SSD%Max_History  = Max_History
     SSD%Active_Years = ta
     SSD%Quite_Years  = tq
!
!****************************************************************************************************
! Read the channel energies and the OLTARIS SPE Energies
!****************************************************************************************************
!
     If ( .not. SSD%Read_Data ( CEFILE, SEFILE, CIFILE ) ) Then
        Write ( *, '(a)' ) 'Statistical_SPE: Read_Data failed'
        Return
     End If
!
!****************************************************************************************************
! Determine poisson parameter for model and check for appropriateness
! Poisson only works accurately when 0 < lambda <= 30
! If 0 quiet years are supplied, the program executes the one-component model
!****************************************************************************************************
!
     If ( .not. SSD%Set_Lambda() ) Then
        Write ( *, '(a)' ) 'Statistical_SPE: Set_Lambda failed'
        Return
     End If
!
!****************************************************************************************************
! Allocate Data
!****************************************************************************************************
!
     Allocate ( SSD%Fluence(SSD%Max_history,SSD%CE%get_Number()), source=0.0_rkind )
!
!****************************************************************************************************
! Start of Monte Carlo Loop
!****************************************************************************************************
!
     Do history = 1, SSD%Max_History
!
!****************************************************************************************************
! Determine Number of GLE episodes for mission duration
! Satisfies: Draw the number of GLE episodes occurring during the mission from either:
!            P(lambda = 1.002*t) (one-component model) or 
!            P(lambda = 1.312*ta + 0.102*tq) (two-component model), 
!            where P denotes the Poisson distribution and ta and tq are 
!            the mission durations (in years) during the active and quiet parts 
!            of the solar cycle, respectively.
! Determine the total number of events per episode
! Satisfies: For each episode, draw the number of GLE events per episode from 
!            L(p = 0.449), where L denotes the logarithmic distribution.
!****************************************************************************************************
!
        If ( .not. SSD%Number_Episodes() ) Then
           Write ( *, '(a,i10)' ) 'Statistical_SPE: Number_Episodes failed at history ', history
           Return
        End If
!
!****************************************************************************************************
! Determine the total number of each kind of events per episode
!    Small
!    ESP
!    Normal
! Satisfies: 8/67 ~ 11.9% of the total number of GLEs are assumed to be small.
!            6/54 ~ 11.1% of the remaining (non-small) GLEs are assumed to have an ESP component.
!****************************************************************************************************
!
        If ( .not. SSD%Number_Kind_Per_Episodes() ) Then
           Write ( *, '(a,i10)' ) 'Statistical_SPE: Number_Kind_Per_Episode failed at history ', history
           Return
        End If
!
!****************************************************************************************************
! Allocate memory for fluence calculations
!****************************************************************************************************
!
        If ( .not. SSD%Episode_Type_Allocate() ) Then
           Write ( *, '(a,i10)' ) 'Statistical_SPE: Episode_Type_Allocation failed at history ', history
           Return
        End If
!
!****************************************************************************************************
! Draw the GLE spectral parameters and find a fluence
! Satisfies: For each normal GLE and ESP component, draw the spectral parameters according to 
!            equations (8a)–(8d). If the resulting spectra is unphysical, draw the parameters again.
!
!            For each small GLE, draw the spectral parameters according to equations (10a)–(10d). 
!            If the resulting spectra is unphysical, draw the parameters again.
!
!            For each GLE and ESP, calculate the fluences for specified rigidities / energies 
!            using equations (1) and (5).
!****************************************************************************************************
!
        If ( .not. SSD%Draw_SPEs() ) Then
           Write ( *, '(a,i10)' ) 'Statistical_SPE: Draw_SPEs failed at history ', history
           Return
        End If
!
!****************************************************************************************************
! Add the SML/ESP/NRM%Number_Per_Episode for a total fluence spectrum
! Satisfies: Calculate the sum of the fluences of separate events in each rigidity / energy 
!            to get mission-integrated fluences.
!****************************************************************************************************
!
        Do channel = 1, SSD%CE%get_Number()
           SSD%Fluence(history,channel) = sum(SSD%SML%get_FD_Fluence(channel)) + &
                                          sum(SSD%ESP%get_FD_Fluence(channel)) + &
                                          sum(SSD%NRM%get_FD_Fluence(channel))
        End Do
!
!****************************************************************************************************
! Deallocate memory for spectral parameters
!****************************************************************************************************
!
        If ( .not. SSD%Episode_Type_Deallocate() ) Then
           Write ( *, '(a,i10)' ) 'Statistical_SPE: Episode_Per_Deallocate failed at history ', history
           Return
        End If
!
!****************************************************************************************************
! End of Monte Carlo Loop
!****************************************************************************************************
!
     End Do
!
!****************************************************************************************************
! Output OLTARIS Energy/Fluence data
!****************************************************************************************************
!
     If ( .not. SSD%Write_Data() ) Then
        Write ( *, '(a)' ) 'Statistical_SPE: Write_Data failed'
        Return
     End If
!
!
!****************************************************************************************************
! Successful if here
!****************************************************************************************************
!
     Success = .true.
!
  End Procedure Statistical_SPE
!
!====================================================================================================
!
  Module Procedure Set_Lambda
     Success = .false.
     If ( SSD%Quite_Years .eq. 0_ikind ) Then
        SSD%lambda =  1.002_rkind * Real(SSD%Active_Years,rkind)
     Else
        SSD%lambda = (1.312_rkind * Real(SSD%Active_Years,rkind)) + (0.102_rkind * Real(SSD%Quite_Years,rkind))
     End If
     If ( ( SSD%lambda .gt. 30.0_rkind )  .or.  ( SSD%lambda .le. 0.0_rkind ) ) Then
        Write ( *, '(a,1pe14.7)' ) 'Statistical_SPE: Lambda needs to be between 0 and 30 and is: ', SSD%lambda
        Return
     End If
     Success = .true.
  End Procedure Set_Lambda
!
!====================================================================================================
!
  Module Procedure Read_Data
!
     Success = .false.
!
     If ( .not. SSD%CE%Read_Channel_Energies         ( CEFILE ) ) Then
        Write ( *, '(a)' ) 'Read_Data: read channel energies failed'
        Return
     End If
!
     If ( .not. SSD%SE%Read_SPE_Energies             ( SEFILE ) ) Then
        Write ( *, '(a)' ) 'Read_Data: read OLTARIS SPE energies failed'
        Return
     End If
!
     If ( .not. SSD%CI%Read_Confidence_Interval_Data ( CIFILE ) ) Then
        Write ( *, '(a)' ) 'Read_Data: read OLTARIS SPE energies failed'
        Return
     End If
!
     Success = .true.
!
  End Procedure Read_Data
!
!====================================================================================================
!
  Module Procedure Number_Episodes
!
!    alpha - Parameter for Log distribution, determined by Analysis Reference
     Real(KIND=rkind), Parameter :: alpha = 0.449_rkind
     Integer(KIND=ikind)         :: episode
!
     Success = .false.
!
     SSD%Number_GLE_Episodes = -1_ikind
     Do While ( SSD%Number_GLE_Episodes .lt. 0_ikind )
        SSD%Number_GLE_Episodes = SSD%PD%Poisson_distribution ( SSD%lambda )
     End Do
!
     Allocate ( SSD%Number_GLE_Events_Per_Episode ( SSD%Number_GLE_Episodes ) )
!
     SSD%Total_GLE_Events_Per_Episode = 0_ikind
     Do episode = 1, SSD%Number_GLE_Episodes
        SSD%Number_GLE_Events_Per_Episode(episode) = SSD%LD%Log_Distribution( alpha )
        SSD%Total_GLE_Events_Per_Episode = SSD%Total_GLE_Events_Per_Episode + SSD%Number_GLE_Events_Per_Episode(episode)
     End Do
!
     Success = .true.
!
  End Procedure Number_Episodes
!
!====================================================================================================
!
  Module Procedure Number_Kind_Per_Episodes
!
     Success = .false.
!
     If ( .not. SSD%SML%set_SD_Number_Per_Episode ( SSD%SML%get_Number_Small_GLE ( SSD%Total_GLE_Events_Per_Episode ) ) ) Then
        Write ( *, '(a)' ) 'Number_Kind_Per_Episode: SML%set_SD_Number_Per_Episode failed'
        Return
     End If
     If ( .not. SSD%ESP%set_SD_Number_Per_Episode ( SSD%ESP%get_Number_ESP_GLE   ( SSD%Total_GLE_Events_Per_Episode - SSD%SML%get_SD_Number_Per_Episode() ) ) ) Then
        Write ( *, '(a)' ) 'Number_Kind_Per_Episode: ESP%set_SD_Number_Per_Episode failed'
        Return
     End If
     If ( .not. SSD%NRM%set_SD_Number_Per_Episode ( SSD%Total_GLE_Events_Per_Episode - SSD%SML%get_SD_Number_Per_Episode() - SSD%ESP%get_SD_Number_Per_Episode() ) ) Then
        Write ( *, '(a)' ) 'Number_Kind_Per_Episode: NRM%set_SD_Number_Per_Episode failed'
        Return
     End If
!
     Success = .true.
!
  End Procedure Number_Kind_Per_Episodes
!
!====================================================================================================
!
  Module Procedure Episode_Type_Allocate
!
     Success = .false.
!
     If ( .not. SSD%SML%Allocate_Small_GLE  ( SSD%CE%get_Number() ) ) Then
        Write ( *, '(a)' ) 'Episode_Type_Allocation: Allocate_Small_GLE failed'
        Return
     End If
!
     If ( .not. SSD%ESP%Allocate_ESP_GLE     ( SSD%CE%get_Number() ) ) Then
        Write ( *, '(a)' ) 'Episode_Type_Allocation: Allocate_ESP_GLE failed'
        Return
     End If
!
     If ( .not. SSD%NRM%Allocate_Normal_GLE ( SSD%CE%get_Number() ) ) Then
        Write ( *, '(a)' ) 'Episode_Type_Allocation: Allocate_Normal_GLE failed'
        Return
     End If
!
     Success = .true.
!
  End Procedure Episode_Type_Allocate
!
!====================================================================================================
!
  Module Procedure Draw_SPEs
!
     Success = .false.
!
     If ( .not. SSD%SF%Draw_Spectral_Parameters ( SSD%SML         ) ) Then
        Write ( *, '(a)' ) 'Draw_SPEs: Draw_SML_Spectral_Parameters failed'
        Return
     End If
     If ( .not. SSD%DF%set_Differential_Fluence ( SSD%SML, SSD%CE ) ) Then
        Write ( *, '(a)' ) 'Draw_SPEs: set_Differential_Fluence failed'
        Return
     End If
!
     If ( .not. SSD%SF%Draw_Spectral_Parameters ( SSD%ESP         ) ) Then
        Write ( *, '(a)' ) 'Draw_SPEs: Draw_ESP_Spectral_Parameters failed'
        Return
     End If
     If ( .not. SSD%DF%set_Differential_Fluence ( SSD%ESP, SSD%CE ) ) Then
        Write ( *, '(a)' ) 'Draw_SPEs: set_Differential_Fluence failed'
        Return
     End If
!
     If ( .not. SSD%SF%Draw_Spectral_Parameters ( SSD%NRM         ) ) Then
        Write ( *, '(a)' ) 'Draw_SPEs: Draw_NRM_Spectral_Parameters failed'
        Return
     End If
     If ( .not. SSD%DF%set_Differential_Fluence ( SSD%NRM, SSD%CE ) ) Then
        Write ( *, '(a)' ) 'Draw_SPEs: set_Differential_Fluence failed'
        Return
     End If
!
     Success = .true.
!
  End Procedure Draw_SPEs
!
!====================================================================================================
!
  Module Procedure Episode_Type_Deallocate
!
     Success = .false.
!
     Deallocate ( SSD%Number_GLE_Events_Per_Episode )
     If ( .not. SSD%SML%Deallocate_Small_GLE  ( ) ) Then
        Write ( *, '(a)' ) 'Episode_Type_Deallocate: Deallocate_Small_GLE failed'
        Return
     End If
     If ( .not. SSD%ESP%Deallocate_ESP_GLE    ( ) ) Then
        Write ( *, '(a)' ) 'Episode_Type_Deallocate: Deallocate_ESP_GLE failed'
        Return
     End If
     If ( .not. SSD%NRM%Deallocate_Normal_GLE ( ) ) Then
        Write ( *, '(a)' ) 'Episode_Type_Deallocate: Deallocate_Normal_GLE failed'
        Return
     End If
!
     Success = .true.
!
  End Procedure Episode_Type_Deallocate
!
!====================================================================================================
!
  Module Procedure Write_Data
!
     Integer(KIND=ikind) :: interval
     Character(LEN=64)   :: ctemp
!
     Success = .false.
!
     If ( .not. SSD%OD%Allocate_EF_OLTARIS ( SSD%SE%get_Number(), SSD%CI%get_Number() ) ) Then
        Write ( *, '(a)' ) 'Write_Data: OD%Allocate_EF_OLTARIS failed'
        Return
     End If
!
     If ( .not. SSD%OD%Interpolate_Output ( SSD%Max_History, SSD%CI%get_CI(), SSD%CE%get_E(), SSD%Fluence, SSD%SE%get_E() ) ) Then
        Write ( *, '(a)' ) 'Write_Data: OD%Interpolate_Output failed'
        Return
     End If
!
     If ( .not. SSD%OD%Write_Output ( SSD%CI%get_CI(), SSD%Active_Years, SSD%Quite_Years ) ) Then
        Write ( *, '(a)' ) 'Write_Data: OD%Write_Output failed'
        Return
     End If
!
     If ( .not. SSD%OD%Deallocate_EF_OLTARIS() ) Then
        Write ( *, '(a)' ) 'Write_Data: OD%Deallocate_EF_OLTARIS failed'
        Return
     End If
!
     Success = .true.
!
  End Procedure Write_Data
!
!====================================================================================================
!
End Submodule statistical_spe_data_smod
