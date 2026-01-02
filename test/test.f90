!****************************************************************************************************
!
! Author: Benjamin Jenkins as modified by Robert Singleterry
! Date  : 6 August 2018 as modified 12 March 2020
!
! Purpose: This program executes a Monte Carlo simulation of Differential Fluences in 12 energy 
!          channels for mission durations of one year and greater. This program implemented 
!          the one and two-component Model 2 presented in the below reference. Model one was 
!          not implemented. This program is not recommended for mission durations shorter than
!          one year due to the low occurrence rate of events used in the data (close to one 
!          event per year), as explained in the below reference.
!
! Analysis Reference: A solar proton fluence model based on ground level enhancement observations
!                     J. Space Weather Space Climnate, Vol. 8, Number A04, 2018
!                     Osku Raukunen, Rami Vainio, Allan YTylka, William Dietrich, Peirs Jiggens,
!                     Daniel Heynderickx, Mark Deirckxsens, Norma Crosby, Urs Ganse, Robert Slipola
!
! Output: Interpolated differential fluence values for two-component Model 2 in the reference
!         in each Energy Channel using log-log space linear interpolation to the OLTARIS energy grid
!
!****************************************************************************************************
!
Program simulation
!
  Use kind_parameters_mod
  Use random_number_data_mod
  Use command_line_argument_data_mod
  Use channel_energy_data_mod
  Use differential_fluence_data_mod
  Use esp_gle_data_mod
  Use small_gle_data_mod
  Use normal_gle_data_mod
  Use spe_energy_data_mod
  Use poisson_distribution_data_mod
  Use log_distribution_data_mod
  Use spectrum_function_data_mod
  Use confidence_interval_data_mod
  Use output_data_mod
!
  Implicit None
!
!****************************************************************************************************
! Max_history - Maximum amount of histories to use (100,000 to match Analysis References' method)
!****************************************************************************************************
!
  Integer(KIND=ikind) :: Max_history
!
!****************************************************************************************************
! History                       - Current history 
! Number_GLE_Episodes           - Number of GLE episodes from Poisson distribution
! Total_GLE_Events_Per_Episode  - Sum of GLE events across all episodes
! i                             - Used for iteration
! ta                            - Amount of active years for two-component model
! tq                            - Amount of quiet years for two-component model
! Number_GLE_Events_Per_Episode - GLE events per episode, based on Poisson distribution
!****************************************************************************************************
!
  Integer(KIND=ikind)                            :: history, Number_GLE_Episodes, Total_GLE_Events_Per_Episode
  Integer(KIND=ikind)                            :: ta, tq, episode, channel, interval
  Integer(KIND=ikind), Allocatable, Dimension(:) :: Number_GLE_Events_Per_Episode
!
!****************************************************************************************************
! alpha       - Parameter for Log distribution, determined by Analysis Reference
! lambda      - Parameter for Poisson distribution used for determining number of GLE episodes
! Fluence     - Sum of fluences across energy grid
!****************************************************************************************************
!
  Real(KIND=rkind), Parameter                   :: alpha = 0.449_rkind
  Real(KIND=rkind)                              :: lambda
  Real(KIND=rkind), Allocatable, Dimension(:,:) :: Fluence
!
!****************************************************************************************************
! cta      - First command line argument: Number of active years
! ctq      - Second command line arugment: Number of quiet years
! chistory - Third command line argument: Number of histories to run
! ctemp    - Temporary variable
!****************************************************************************************************
!
  Character(LEN=64) :: cta, ctq, chistory, ctemp
!
!****************************************************************************************************
! Error     - True when no command line arguments are supplied
! converged - True when all convergence checks have converged at each energy channel
!****************************************************************************************************
!
  Logical :: Error, converged
!
!****************************************************************************************************
! CE   - Channel Energy Data
! SE   - SPE Energy Data for Interpolation
! SML  - Small GLE Data 
! ESP  - ESP GLE Data
! NRM  - Normal GLE Data
!****************************************************************************************************
!
  Type ( Command_Line_Argument_Data ) :: CLAD
  Type ( Random_Number_Data )         :: RND
  Type ( Channel_Energy_Data )        :: CE
  Type ( SPE_Energy_Data )            :: SE
  Type ( Poisson_Distribution_Data )  :: PD
  Type ( Log_Distribution_Data )      :: LD
  Type ( Spectrum_Function_Data )     :: SF
  Type ( Differential_Fluence_Data )  :: DF
  Type ( Small_GLE_Data )             :: SML
  Type ( ESP_GLE_Data )               :: ESP
  Type ( Normal_GLE_Data )            :: NRM
  Type ( Confidence_Interval_Data )   :: CI
  Type ( Output_Data )                :: OD
!
!****************************************************************************************************
! TEST: Initialize random number for repeatablity
!****************************************************************************************************
!
  Integer(KIND=ikind)                            :: LU, i
  Real(KIND=rkind)                               :: dum
  Real(KIND=rkind), Allocatable, Dimension(:,:)  :: Check_F_OLTARIS
  Character(LEN=1024)                            :: FILE
! Test End
!
!****************************************************************************************************
! Read in command line arguments
!****************************************************************************************************
!
  Error = CLAD%Command_Line_Argument ( 1, cta )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(cta), '-'
     Write (*,'(a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'(a)') 'For the 1 component model, put 0 as the number of quiet years'
     Error Stop 'Program Abort'
  End If
!
  Error = CLAD%Command_Line_Argument ( 2, ctq )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(ctq), '-'
     Write (*,'(a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'(a)') 'For the 1 component model, put 0 as the number of quiet years for the second parameter'
     Error Stop 'Program Abort'
  Else
     Read ( cta, * ) ta
     Read ( ctq, * ) tq
     Write (*,'(a,2(i2,1x))') 'Executing Model 2 with ta and tq = ', ta, tq
  End If
!
  Error = CLAD%Command_Line_Argument ( 3, chistory )
  If ( Error ) Then
     Write (*,'(a)') 'Something wrong with command line input:'
     Write (*,'(a)') 'Must supply 3th argument (number of histories).'
     Error Stop 'Program Abort'
  Else 
     Read ( chistory, * ) Max_history
  End If
!
!****************************************************************************************************
! Determine poisson parameter for model and check for appropriateness
! Poisson only works accurately when 0 < lambda <= 30
! If 0 quiet years are supplied, the program executes the one-component model
!****************************************************************************************************
!
  If ( tq .eq. 0 ) Then
     lambda = 1.002_rkind * ta
  Else
     lambda = (1.312_rkind * ta) + (0.102_rkind * tq)
  End If
!
  If ( lambda .gt. 30.0_rkind  .or.  lambda .le. 0.0_rkind ) Then
     Write (*,*) 'Lambda needs to be between 0 and 30'
     Error Stop 'Program Aborted'
  End If
!
!****************************************************************************************************
! Read the channel energies
!****************************************************************************************************
!
  Call CE%Read_Channel_Energies ( )
!
!****************************************************************************************************
! Read the OLTARIS SPE energies
!****************************************************************************************************
!
  Call SE%Read_SPE_Energies ( )
!
!****************************************************************************************************
! Allocate Data
!****************************************************************************************************
!
  Allocate ( Fluence(Max_history,CE%Number), source=0.0_rkind )
!
!****************************************************************************************************
! Set initial history number
!****************************************************************************************************
!
  history = 0_ikind
  converged = .false.
!
!****************************************************************************************************
! Start of Monte Carlo Loop
!****************************************************************************************************
!
  Do While ( .not. converged )
!
     history = history + 1_ikind
!
!****************************************************************************************************
! Determine Number of GLE episodes for mission duration
! Satisfies: Draw the number of GLE episodes occurring during the mission from either:
!            P(lambda = 1.002*t) (one-component model) or 
!            P(lambda = 1.312*ta + 0.102*tq) (two-component model), 
!            where P denotes the Poisson distribution and ta and tq are 
!            the mission durations (in years) during the active and quiet parts 
!            of the solar cycle, respectively.
!****************************************************************************************************
!
     Number_GLE_Episodes = -1_ikind
     Do While ( Number_GLE_Episodes .lt. 0_ikind )
        Number_GLE_Episodes = PD%Poisson_distribution ( RND, lambda )
     End Do
!
!****************************************************************************************************
! Determine the total number of events per episode
! Satisfies: For each episode, draw the number of GLE events per episode from 
!            L(p = 0.449), where L denotes the logarithmic distribution.
!****************************************************************************************************
!
     Allocate ( Number_GLE_Events_Per_Episode ( Number_GLE_Episodes ) )
     Total_GLE_Events_Per_Episode = 0_ikind
     Do episode = 1, Number_GLE_Episodes
        Number_GLE_Events_Per_Episode(episode) = LD%Log_Distribution( RND, alpha )
        Total_GLE_Events_Per_Episode = Total_GLE_Events_Per_Episode + Number_GLE_Events_Per_Episode(episode)
     End Do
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
     SML%SD%Number_Per_Episode = SML%Number_Small_GLE ( Total_GLE_Events_Per_Episode )
     ESP%SD%Number_Per_Episode = ESP%Number_ESP_GLE   ( Total_GLE_Events_Per_Episode - SML%SD%Number_Per_Episode )
     NRM%SD%Number_Per_Episode = Total_GLE_Events_Per_Episode - SML%SD%Number_Per_Episode - ESP%SD%Number_Per_Episode
!
!****************************************************************************************************
! Allocate memory for fluence calculations
!****************************************************************************************************
!
     Call SML%Allocate_Small_GLE  ( CE%Number )
     Call ESP%Allocate_ESP_GLE    ( CE%Number )
     Call NRM%Allocate_Normal_GLE ( CE%Number )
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
     Call SF%Draw_SML_Spectral_Parameters ( RND, SML     )
     Call DF%Differential_SML_Fluence     (      SML, CE )
!
     Call SF%Draw_ESP_Spectral_Parameters ( RND, ESP     )
     Call DF%Differential_ESP_Fluence     (      ESP, CE )
!
     Call SF%Draw_NRM_Spectral_Parameters ( RND, NRM     )
     Call DF%Differential_NRM_Fluence     (      NRM, CE )
!
!****************************************************************************************************
! Add the SML/ESP/NRM%Number_Per_Episode for a total fluence spectrum
! Satisfies: Calculate the sum of the fluences of separate events in each rigidity / energy 
!            to get mission-integrated fluences.
!****************************************************************************************************
!
     Do channel = 1, CE%Number
           Fluence(history,channel) = sum(SML%FD%Fluence(channel,:)) + sum(ESP%FD%Fluence(channel,:)) + sum(NRM%FD%Fluence(channel,:))
     End Do
!
!****************************************************************************************************
! Deallocate memory for spectral parameters
!****************************************************************************************************
!
     Deallocate ( Number_GLE_Events_Per_Episode )
     Call SML%Deallocate_Small_GLE  ( )
     Call ESP%Deallocate_ESP_GLE    ( )
     Call NRM%Deallocate_Normal_GLE ( )
!
!****************************************************************************************************
! Exit when Max_history reached
!****************************************************************************************************
!
     If ( history .eq. Max_history ) Then
        converged = .true.
     End If
!
!****************************************************************************************************
! End of Monte Carlo Loop
!****************************************************************************************************
!
  End Do
!
!****************************************************************************************************
! Read Confidence Intervals from CI.dat
!****************************************************************************************************
!
  Call CI%Read_Confidence_Interval_Data ( )
!
! Test: Read in check values
  FILE = 'tylka_nn.nn_ann_qnn.sss'
  Write ( FILE(14:15), '(i2.2)' ) ta
  Write ( FILE(18:19), '(i2.2)' ) tq
  Allocate ( Check_F_OLTARIS(SE%Number,CI%Number) )
  Do interval = 1, CI%Number
     Write ( ctemp, '(f5.2)' ) CI%CI(interval)
     FILE(7:11) = adjustl(ctemp)
     FILE(21:23) = 'prn'
     Open ( newunit=LU, file='In/'//FILE, status='old' )
     Do channel = 1, SE%Number
        Read ( unit=LU, fmt=* ) dum, Check_F_OLTARIS(channel,interval)
     End Do
     Close ( unit=LU )
  End Do
! Test End
!****************************************************************************************************
! Interpolate and write out data
!****************************************************************************************************
!            12345678901234567890123
!                  12345  12  12 123
  OD%FILE = 'tylka_nn.nn_ann_qnn.sss'
  Write ( OD%FILE(14:15), '(i2.2)' ) ta
  Write ( OD%FILE(18:19), '(i2.2)' ) tq
!
  Do interval = 1, CI%Number
     Call OD%Interpolate_Output ( Max_History, CI%CI(interval), CE, Fluence, SE )
     Write ( ctemp, '(f5.2)' ) CI%CI(interval)
     OD%FILE(7:11) = adjustl(ctemp)
     Call OD%Write_Output ( )
! Test: Check test values
     If ( Any ( absolute ( OD%F_OLTARIS, Check_F_OLTARIS(:,interval) ) .gt. 2.01e-6_rkind ) ) Then
        Write (*,*) 'Error at confidence interval: ', CI%CI(interval)
        Do channel = 1, SE%Number
           Write (*,*) OD%F_OLTARIS(channel), Check_F_OLTARIS(channel,interval), abs(OD%F_OLTARIS(channel)-Check_F_OLTARIS(channel,interval))/Check_F_OLTARIS(channel,interval)
        End Do
        Error Stop "Test Failed"
     End If
! Test End
  End Do
!
!****************************************************************************************************
! Interpolate and write out data
!****************************************************************************************************
!
  Print *, 'Test passed.'
!
Contains
!
  elemental function absolute ( val, expect ) result ( re )
    implicit none
    real(KIND=rkind), Intent(in) :: val, expect
    logical                      :: failed
    real(KIND=rkind)             :: re
    re = abs ( val - expect ) / expect
 end function absolute
!
End Program simulation
