Submodule ( spe_energy_data_mod ) spe_energy_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
! Subroutine to read in OLTARIS energy grid from spe_energy.dat and allocate SE Energy data
!****************************************************************************************************
!
  Module Procedure Read_SPE_Energies
    Integer(kind=ikind) :: LU
    SE%FILE = 'spe_energy.dat'
    Open ( newunit=LU, file=SE%FILE, status='old' )
    Read ( unit=LU, fmt=* ) SE%Number
    Allocate ( SE%E(SE%Number) )
    Read ( unit=LU, fmt=* ) SE%E
    Close ( unit=LU )
  End Procedure Read_SPE_Energies
!
End Submodule spe_energy_data_smod
