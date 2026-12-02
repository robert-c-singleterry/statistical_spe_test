Program test
!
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
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use statistical_spe_data_mod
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
! ta - Amount of active years for a one-component or a two-component model
! tq - Amount of quiet years for two-component model
!****************************************************************************************************
!
  Integer(KIND=ikind) :: ta, tq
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
! CEFILE - Channel Energy file
! SEFILE - SPE (OLTARIS) Energy file
! CIFILE - Confidence Interval value file
!****************************************************************************************************
!
  Character(LEN=1024) :: CEFILE, SEFILE, CIFILE
!
!****************************************************************************************************
! Error - True when no command line arguments are supplied
!****************************************************************************************************
!
  Logical :: Error
!
!****************************************************************************************************
! CLAD - Command line interface
! SSD  - Statistical SPE calculation data
!****************************************************************************************************
!
  Type ( Command_Line_Argument_Data ) :: CLAD
  Type ( Statistical_SPE_Data  )      :: SSD
!
!****************************************************************************************************
! TEST variables
!****************************************************************************************************
!
  Integer(KIND=ikind)                           :: LU, interval, channel, arg
  Real(KIND=rkind)                              :: dum
  Real(KIND=rkind), Allocatable, Dimension(:,:) :: Check_F_OLTARIS
  Character(LEN=1024)                           :: FILE
!
!****************************************************************************************************
! Read in command line arguments
!****************************************************************************************************
!
  arg = 1
  Error = CLAD%Command_Line_Argument ( arg, cta )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(cta), '-'
     Write (*,'( a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'( a)') 'For the 1 component model, put 0 as the number of quiet years'
     Write (*,'( a)') 'The number of Monte Carlo histories'
     Write (*,'( a)') 'The channel energy file name'
     Write (*,'( a)') 'The OLTARIS SPE energy file name'
     Write (*,'( a)') 'The confidence interval file name'
     Error Stop 'Program Abort'
  Else
     Read ( cta, * ) ta
     Write (*,'(a,2(i2,1x))') 'Active years = ', ta
  End If
!
  arg = arg + 1_ikind
  Error = CLAD%Command_Line_Argument ( arg, ctq )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(ctq), '-'
     Write (*,'( a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'( a)') 'For the 1 component model, put 0 as the number of quiet years for the second parameter'
     Write (*,'( a)') 'The number of Monte Carlo histories'
     Write (*,'( a)') 'The channel energy file name'
     Write (*,'( a)') 'The OLTARIS SPE energy file name'
     Write (*,'( a)') 'The confidence interval file name'
     Error Stop 'Program Abort'
  Else
     Read ( ctq, * ) tq
     If ( tq .eq. 0_ikind ) Then
        Write (*,'(a,i2)') 'Using the 1 component model with active years = ', ta
     Else
        Write (*,'(a,2(i2,1x))') 'Using the 2 component model with active and quiet years = ', ta, tq
     End If
  End If
!
  arg = arg + 1_ikind
  Error = CLAD%Command_Line_Argument ( arg, chistory )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(chistory), '-'
     Write (*,'( a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'( a)') 'For the 1 component model, put 0 as the number of quiet years for the second parameter'
     Write (*,'( a)') 'The number of Monte Carlo histories'
     Write (*,'( a)') 'The channel energy file name'
     Write (*,'( a)') 'The OLTARIS SPE energy file name'
     Write (*,'( a)') 'The confidence interval file name'
     Error Stop 'Program Abort'
  Else
     Read ( chistory, * ) Max_history
     Write ( *, '(a,i10)' ) 'The number of Monte Carlo Histories is ', Max_History
  End If
!
  arg = arg + 1_ikind
  Error = CLAD%Command_Line_Argument ( arg, CEFILE )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(CEFILE), '-'
     Write (*,'( a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'( a)') 'For the 1 component model, put 0 as the number of quiet years for the second parameter'
     Write (*,'( a)') 'The number of Monte Carlo histories'
     Write (*,'( a)') 'The channel energy file name'
     Write (*,'( a)') 'The OLTARIS SPE energy file name'
     Write (*,'( a)') 'The confidence interval file name'
     Error Stop 'Program Abort'
  Else
     Write (*,'(3a)') 'The file for the Channel Energies     is -', trim(CEFILE), '-'
  End If
!
  arg = arg + 1_ikind
  Error = CLAD%Command_Line_Argument ( arg, SEFILE )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(SEFILE), '-'
     Write (*,'( a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'( a)') 'For the 1 component model, put 0 as the number of quiet years for the second parameter'
     Write (*,'( a)') 'The number of Monte Carlo histories'
     Write (*,'( a)') 'The channel energy file name'
     Write (*,'( a)') 'The OLTARIS SPE energy file name'
     Write (*,'( a)') 'The confidence interval file name'
     Error Stop 'Program Abort'
  Else
     Write (*,'(3a)') 'The file for the OLTARIS SPE Energies is -', trim(SEFILE), '-'
  End If
!
  arg = arg + 1_ikind
  Error = CLAD%Command_Line_Argument ( arg, CIFILE )
  If ( Error ) Then
     Write (*,'(3a)') 'Something wrong with command line input: -', trim(CIFILE), '-'
     Write (*,'( a)') 'For the 2 component model, put in two integer values for number of active years and quiet years'
     Write (*,'( a)') 'For the 1 component model, put 0 as the number of quiet years for the second parameter'
     Write (*,'( a)') 'The number of Monte Carlo histories'
     Write (*,'( a)') 'The channel energy file name'
     Write (*,'( a)') 'The OLTARIS SPE energy file name'
     Write (*,'( a)') 'The confidence interval file name'
     Error Stop 'Program Abort'
  Else
     Write (*,'(3a)') 'The file for the Confidence Intervals is -', trim(CIFILE), '-'
  End If
!
!****************************************************************************************************
! Run Monte Carlo on all recorded SPE data
!****************************************************************************************************
!
  If ( .not. SSD%Statistical_SPE ( ta, tq, Max_History, CEFILE, SEFILE, CIFILE ) ) Then
     Error Stop "Statistical_SPE failed"
  End If
!
!****************************************************************************************************
! Test passed if here
!****************************************************************************************************
!
  Print *, 'Test passed.'
!
End Program test
