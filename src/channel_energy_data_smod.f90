Submodule ( channel_energy_data_mod ) channel_energy_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Read_Channel_Energies
!
!****************************************************************************************************
! Subroutine to read channel energies from channel_energies.dat and calculate rigidities 
!****************************************************************************************************
!
    Use rigidity_data_mod
!
!****************************************************************************************************
! Local
!   convert - Parameter to convert rigidity from MV to GV
!   i       - Used for iteration
!   n       - Used for iteration
!   LU      - Unit for Newunit File I/O
!   E       - Energies read from channel_energies.dat
!****************************************************************************************************
!
    Real ,Parameter                 :: convert = 1.0d-3 
    Integer                         :: i, n, LU
    Real ,Allocatable ,Dimension(:) :: E
    Type ( Rigidity_Data )          :: RD
!
!****************************************************************************************************
! Assume failure
!****************************************************************************************************
!
    Success = .false.
!
!****************************************************************************************************
! Read in and allocate Channel bin energies: E (MeV)
!****************************************************************************************************
!
    Open ( newunit=LU, file=FILE, status='old' )
    Read ( unit=LU, fmt=* ) n
    Allocate ( E(n) )
    Do i = 1, n
       Read ( unit=LU, fmt=* ) E(i)
    End Do
    Close ( unit=LU )
!
!****************************************************************************************************
! Allocate CE to number of energies in channel_energies.dat
! Calculate rigidities for each low and high energy
! units: MeV for E and GV for R
!****************************************************************************************************
!
    CE%Number = n - 1
    Allocate ( CE%E(CE%Number), CE%Elow(CE%Number), CE%Ehigh(CE%Number), CE%Rlow(CE%Number), CE%Rhigh(CE%Number) )
    Do i = 1, CE%Number
       CE%Elow(i)  = E(i)
       CE%Ehigh(i) = E(i+1)
       CE%E(i)     = Sqrt ( CE%Elow(i) * CE%Ehigh(i) )
       CE%Rlow(i)  = RD%Rigidity ( CE%Elow(i)  ) * convert
       CE%Rhigh(i) = RD%Rigidity ( CE%Ehigh(i) ) * convert
    End Do
!
    Deallocate ( E )
!
    Success = .true.
!
  End Procedure Read_Channel_Energies
!
!====================================================================================================
!
  Module Procedure get_Number
     num = CE%Number
  End Procedure get_Number
!
!====================================================================================================
!
  Module Procedure get_E_array
     Allocate ( array(CE%Number), source=CE%E )
  End Procedure get_E_array
!
  Module Procedure get_E_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. CE%Number ) ) Then
        Error Stop "get_E_element: input index is not between 1 and CE%Number"
     Else
        element = CE%E(index)
     End If
  End Procedure get_E_element
!
!====================================================================================================
!
  Module Procedure get_Elow_array
     Allocate ( array(CE%Number), source=CE%Elow )
  End Procedure get_Elow_array
!
  Module Procedure get_Elow_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. CE%Number ) ) Then
        Error Stop "get_Elow_element: input index is not between 1 and CE%Number"
     Else
        element = CE%Elow(index)
     End If
  End Procedure get_Elow_element
!
!====================================================================================================
!
  Module Procedure get_Ehigh_array
     Allocate ( array(CE%Number), source=CE%Ehigh )
  End Procedure get_Ehigh_array
!
  Module Procedure get_Ehigh_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. CE%Number ) ) Then
        Error Stop "get_Ehigh_element: input index is not between 1 and CE%Number"
     Else
        element = CE%Ehigh(index)
     End If
  End Procedure get_Ehigh_element
!
!====================================================================================================
!
  Module Procedure get_Rlow_array
     Allocate ( array(CE%Number), source=CE%Rlow )
  End Procedure get_Rlow_array
!
  Module Procedure get_Rlow_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. CE%Number ) ) Then
        Error Stop "get_Rlow_element: input index is not between 1 and CE%Number"
     Else
        element = CE%Rlow(index)
     End If
  End Procedure get_Rlow_element
!
!====================================================================================================
!
  Module Procedure get_Rhigh_array
     Allocate ( array(CE%Number), source=CE%Rhigh )
  End Procedure get_Rhigh_array
!
  Module Procedure get_Rhigh_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. CE%Number ) ) Then
        Error Stop "get_Rhigh_element: input index is not between 1 and CE%Number"
     Else
        element = CE%Rhigh(index)
     End If
  End Procedure get_Rhigh_element
!
!====================================================================================================
!
End Submodule channel_energy_data_smod
