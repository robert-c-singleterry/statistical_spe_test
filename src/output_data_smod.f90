Submodule ( output_data_mod ) output_data_smod
!	
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Allocate_EF_OLTARIS
     Success = .false.
     Allocate ( OD%E_OLTARIS(idx1,idx2), source=0.0_rkind )
     Allocate ( OD%F_OLTARIS(idx1,idx2), source=0.0_rkind )
     Success = .true.
  End Procedure Allocate_EF_OLTARIS
!
!====================================================================================================
!
  Module Procedure Deallocate_EF_OLTARIS
     Success = .false.
     Deallocate ( OD%E_OLTARIS, OD%F_OLTARIS )
     Success = .true.
  End Procedure Deallocate_EF_OLTARIS
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to write OLTARIS Interpolated Fluences to files at varying Confidence Levels
!****************************************************************************************************
!
  Module Procedure Write_Output
!
!****************************************************************************************************
! Local 
!   i    - Used for iteration
!   LU   - Unit for Newunit File I/O
!   zero - Placeholder for '0'
!****************************************************************************************************
!
     Integer(KIND=ikind)                         :: interval, i, LU
     Real(KIND=rkind), Allocatable, Dimension(:) :: zero, temp
     Character(LEN=32)                           :: ctemp
!
     Success = .false.
!
!               12345678901234567890123
!                     12345  12  12 123
     OD%FILE = 'tylka_nn.nn_ann_qnn.sss'
!
     Write ( ctemp, '(i2.2)' ) Active_Years
     OD%FILE(14:15) = trim(ctemp)
!
     Write ( ctemp, '(i2.2)' ) Quite_Years
     OD%FILE(18:19) = trim(ctemp)
!
! Setup the zero array
!
     Allocate ( zero(OD%Number_OLTARIS), Source=0.0_rkind )
!
! Setup the temp array (to keep gfortran 16 from segfaulting)
!
     Allocate ( temp(OD%Number_OLTARIS), Source=0.0_rkind )
!
! Loop over all confidence intervals
!
     Do interval = 1, OD%Number_Intervals
!
        Write ( ctemp, '(f5.2)' ) CI(interval)
        OD%FILE(07:11) = trim(ctemp)
!
! Write the file for EXCEL ploting
!
        OD%FILE(21:23) = 'prn'
        Write (*,'(3a)') 'Writing -', trim(OD%FILE), '-'
        Open ( newunit=LU, file=OD%FILE, status='replace' )
        Do i = 1, OD%Number_OLTARIS
           Write ( unit=LU, fmt=3 ) OD%E_OLTARIS(i,interval), OD%F_OLTARIS(i,interval)
        End Do
        Close ( unit=LU )
!
! Write the OLTARIS formatted file for use in OLTARIS
!
        OD%FILE(21:23) = 'dat'
        Write (*,'(3a)') 'Writing -', trim(OD%FILE), '-'
        Open ( newunit=LU, file=OD%FILE, status='replace' )
        Write ( unit=LU, fmt=1 ) 1, OD%Number_OLTARIS, 1, 6
        temp(:) = OD%F_OLTARIS(:,interval)
        Write ( unit=LU, fmt=2 ) zero, temp, zero, zero, zero, zero
        Close ( unit=LU )
!
     End Do
!
! Deallocate the zero array
!
     Deallocate ( zero, temp )
!
     Success = .true.
!
1    Format ( 4I7 )
2    Format ( :, 5(1x,1pe14.7) )
3    Format ( 2 (1pe14.7,1x) )
!
  End Procedure Write_Output
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to sort fluences in ascending order and interpolate when using reference Author's method
!****************************************************************************************************
!
  Module Procedure Interpolate_Output
!
     Use sort_data_mod
!
!****************************************************************************************************
! Local
!   i        - Used for iteration
!   CL       - Confidence Level
!   Sorted_F - Sorted Fluences
!****************************************************************************************************
!
     Integer(KIND=ikind)                           :: interval, channel, CL
     Real(KIND=rkind), Allocatable, Dimension(:,:) :: Sorted_F
     Type ( Sort_Data )                            :: SD
!
     Success = .false.
!
! Store indexes
!
     OD%Number_OLTARIS   = Size ( OD%F_OLTARIS, dim=1 )
     OD%Number_Intervals = Size ( OD%F_OLTARIS, dim=2 )
!
! Store F in a temp variable Sorted_F
!
     Allocate ( Sorted_F(Max_History,Size(E)), Source=F )
!
! Sort the flux data thru history for each channel number
!
     If ( SD%set_Method ( SD%get_Quick_Sort() ) ) Then
        Do channel = 1, Size(E)
           Sorted_F(:,channel) = SD%sort_data ( Sorted_F(:,channel) )
        End Do
     Else
        Write ( *, '(a)' ) 'Interpolate_Output: set_Method for Quick sorting failed'
        Return
     End If
!
! Loop over all confidence intervals
!
     Do interval = 1, OD%Number_Intervals
!
! Get Confidence level out of Max_History data
!
        CL = Real(Max_History,rkind) * ( CI(interval) / 100.0_rkind )
!
! Interpolate 
!
        OD%E_OLTARIS(:,interval) = I
        OD%F_OLTARIS(:,interval) = Interpolation ( E, Sorted_F(CL,:), I )
!
     End Do
!
     Deallocate ( Sorted_F )
!
     Success = .true.
!
  End Procedure Interpolate_Output
!
!====================================================================================================
!
  Module Procedure get_E_OLTARIS_array
     array = OD%E_OLTARIS
  End Procedure get_E_OLTARIS_array
!
  Module Procedure get_F_OLTARIS_array
     array = OD%F_OLTARIS
  End Procedure get_F_OLTARIS_array
!
!====================================================================================================
!
  Module Procedure get_E_OLTARIS_interval
     If ( ( interval .lt. 1 )  .or.  ( interval .gt. OD%Number_Intervals ) ) Then
        Error Stop "get_E_OLTARIS_interval: input interval not between 1 and Number_Intervals"
     Else
        array = OD%E_OLTARIS(:,interval)
     End If
  End Procedure get_E_OLTARIS_interval
!
  Module Procedure get_F_OLTARIS_interval
     If ( ( interval .lt. 1 )  .or.  ( interval .gt. OD%Number_Intervals ) ) Then
        Error Stop "get_F_OLTARIS_interval: input interval not between 1 and Number_Intervals"
     Else
        array = OD%F_OLTARIS(:,interval)
     End If
  End Procedure get_F_OLTARIS_interval
!
!====================================================================================================
!
  Module Procedure get_E_OLTARIS_element
     If ( ( interval .lt. 1 )  .or.  ( interval .gt. OD%Number_Intervals ) ) Then
        Error Stop "get_E_OLTARIS_interval: input interval not between 1 and Number_Intervals"
     Else
        If ( ( oltaris .lt. 1 )  .or.  ( oltaris .gt. OD%Number_OLTARIS ) ) Then
           Error Stop "get_E_OLTARIS_interval: input oltaris not between 1 and Number_OLTARIS"
        Else
           element = OD%E_OLTARIS(oltaris,interval)
        End If
     End If
  End Procedure get_E_OLTARIS_element
!
  Module Procedure get_F_OLTARIS_element
     If ( ( interval .lt. 1 )  .or.  ( interval .gt. OD%Number_Intervals ) ) Then
        Error Stop "get_F_OLTARIS_interval: input interval not between 1 and Number_Intervals"
     Else
        If ( ( oltaris .lt. 1 )  .or.  ( oltaris .gt. OD%Number_OLTARIS ) ) Then
           Error Stop "get_F_OLTARIS_interval: input oltaris not between 1 and Number_OLTARIS"
        Else
           element = OD%F_OLTARIS(oltaris,interval)
        End If
     End If
  End Procedure get_F_OLTARIS_element
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to Interpolate mean fluence and standard deviation to OLTARIS
!****************************************************************************************************
!
  Function Interpolation ( E, F, I ) Result ( R )
!
    Use interpolation_data_mod
!
    Implicit None
!
    Real(KIND=rkind),              Dimension(:), Intent(in)    :: E, F, I
    Real(KIND=rkind), Allocatable, Dimension(:)                :: R
!
    Integer(KIND=ikind)                                        :: o
    Real(KIND=rkind), Allocatable, Dimension(:)                :: lX, lY, lI
    Type ( Interpolation_Data )                                :: ID
!
! Log of E (x data)
!
    Allocate ( lX(Size(E)), source=log10(E)  )
    Allocate ( lY(Size(F)), source=log10(F)  )
    Allocate ( lI(Size(I)), source=log10(I)  )
    Allocate ( R (Size(I)), source=0.0_rkind )
!
    If ( ID%set_Algorithm_Lagrange()  .and.  ID%set_function ( lX, lY )  .and.  ID%set_order ( 1 ) ) Then
!
! Interpolate Mean Fluences i log10 space
!
       Do o = 1, Size(R)
          R(o) = 10.0_rkind ** ID%Interpolate ( lI(o) )
       End Do
!
    Else
!
       Write ( *, '(a)' ) 'Interpolation: set_algorithm or set_function or set_order failed'
       Return
!
    End If
!
! Deallocate local memory
!
    Deallocate ( lX, lY, lI )
!
  End Function Interpolation
!
!====================================================================================================
!
End Submodule output_data_smod
