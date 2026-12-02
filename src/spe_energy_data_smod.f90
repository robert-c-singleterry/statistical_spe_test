Submodule ( spe_energy_data_mod ) spe_energy_data_smod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to read in OLTARIS energy grid from spe_energy.dat and allocate SE Energy data
!****************************************************************************************************
!
  Module Procedure Read_SPE_Energies
     Integer(kind=ikind) :: LU
     Success = .false.
     Open ( newunit=LU, file=FILE, status='old' )
     Read ( unit=LU, fmt=* ) SE%Number
     Allocate ( SE%E(SE%Number) )
     Read ( unit=LU, fmt=* ) SE%E
     Close ( unit=LU )
     Success = .true.
  End Procedure Read_SPE_Energies
!
!====================================================================================================
!
  Module Procedure get_Number
     num = SE%Number
  End Procedure get_Number
!
!====================================================================================================
!
  Module Procedure get_E
     Allocate ( array(SE%Number), source=SE%E )
  End Procedure get_E
!
!====================================================================================================
!
End Submodule spe_energy_data_smod
