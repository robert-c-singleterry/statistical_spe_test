Submodule ( channel_energy_data_mod ) channel_energy_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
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
! Read in and allocate Channel bin energies: E (MeV)
!****************************************************************************************************
!
    CE%FILE = 'channel_energies.dat'
    Open ( newunit=LU, file=CE%FILE, status='old' )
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
  End Procedure Read_Channel_Energies
!
End Submodule channel_energy_data_smod
