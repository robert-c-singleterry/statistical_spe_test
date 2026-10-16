Submodule ( output_data_mod ) output_data_smod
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
    Integer(KIND=ikind)                           :: i, CL
    Real(KIND=rkind) ,Allocatable ,Dimension(:,:) :: Sorted_F
    Type ( Sort_Data )                            :: SD
!
    Allocate ( Sorted_F(Max_History,CE%Number), Source=F )
!
    If ( SD%set_Method ( SD%get_Quick_Sort() ) ) Then
       Do i = 1, CE%Number
          Sorted_F(:,i) = SD%sort_data ( Sorted_F(:,i) )
       End Do
    Else
       Error Stop "Interpolate_Output: set_Method for Quick sorting failed"
    End If
!
    CL = real(Max_History) * ( P / 100.0_rkind )
!
    Call OD%Interpolation ( CE, Sorted_F(CL,:), SE )
!
    Deallocate ( Sorted_F )
!
  End Procedure Interpolate_Output
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
    Integer(KIND=ikind)                         :: i, LU
    Real(KIND=rkind), Allocatable, Dimension(:) :: zero
!
    Allocate ( zero(OD%Number), Source=0.0_rkind )
!
    OD%FILE(21:23) = 'prn'
    Write (*,'(3a)') 'Writing -', trim(OD%FILE), '-'
    Open ( newunit=LU, file=OD%FILE, status='replace' )
    Do i = 1, OD%Number
       Write (LU,'(1pe14.7)') OD%E_OLTARIS(i), OD%F_OLTARIS(i)
    End Do
    Close ( unit=LU )
!
    OD%FILE(21:23) = 'dat'
    Write (*,'(3a)') 'Writing -', trim(OD%FILE), '-'
    Open ( newunit=LU, file=OD%FILE, status='replace' )
    Write ( unit=LU, fmt=1 ) 1, OD%Number, 1, 6
    Write ( unit=LU, fmt=2 ) zero, OD%F_OLTARIS, zero, zero, zero, zero
    Close ( unit=LU )
!
    Deallocate ( zero )
!
1   Format ( 4I7 )
2   Format ( :, 5(1x,1pe14.7) )
!
  End Procedure Write_Output
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Subroutine to Interpolate mean fluence and standard deviation to OLTARIS
!****************************************************************************************************
!
  Module Procedure Interpolation
!
    Use interpolation_data_mod
!
!****************************************************************************************************
! Local
!   i    - Used for Iteration
!   lF   - log10 of F
!   lCE  - log10 of CE%E
!   lSE  - log10 of SE%E
!****************************************************************************************************
!
    Integer(KIND=ikind)                         :: i
    Real(KIND=rkind), Allocatable, Dimension(:) :: lCE, lSE, lF
    Type ( Interpolation_Data )                 :: ID
!
! Log of CE%E (X data)
!
    Allocate ( lCE(CE%Number) )
    lCE = log10(CE%E)
!
! Log of mean fluences (Y data)
!
    Allocate ( lF(CE%Number) )
    lF = log10(F)
!
! Log of SE%E (interpolate)
!
    Allocate ( lSE(SE%Number) )
    lSE = log10(SE%E)
!
! Set the number of interpolates
!
    OD%Number = SE%Number
!
    If ( ID%set_Algorithm_Lagrange()  .and.  ID%set_function ( lCE, lF )  .and.  ID%set_order ( 1 ) ) Then
!
! Interpolate Mean Fluences
!
       If ( Allocated ( OD%F_OLTARIS ) ) Deallocate ( OD%F_OLTARIS )
       Allocate ( OD%F_OLTARIS(OD%Number) )
       Do i = 1, OD%Number
          OD%F_OLTARIS(i) = 10.0_rkind ** ID%Interpolate ( lSE(i) )
       End Do
!
! Deallocate local memory
!
       Deallocate ( lF, lCE, lSE )
!
! Fill the Energy values
!
       If ( Allocated ( OD%E_OLTARIS ) ) Deallocate ( OD%E_OLTARIS )
       Allocate ( OD%E_OLTARIS(OD%Number), Source=SE%E )
!
    Else
!
       Error Stop "Interpolation: set_algorithm or set_function or set_order failed"
!
    End If
!    
  End Procedure Interpolation
!
End Submodule output_data_smod
