Submodule ( normal_gle_data_mod ) normal_gle_data_smod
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
! Subroutine to Allocate Normal GLE's 
! Spectral Parameters J0, R0, Gamma1, Gamma2 allocated to total number per episode
! Fluence allocated to number of channels and total number per spisode
!****************************************************************************************************
!
  Module Procedure Allocate_Normal_GLE
    Allocate ( name%SD%J0    (name%SD%Number_Per_Episode) )
    Allocate ( name%SD%R0    (name%SD%Number_Per_Episode) )
    Allocate ( name%SD%Gamma1(name%SD%Number_Per_Episode) )
    Allocate ( name%SD%Gamma2(name%SD%Number_Per_Episode) )
    name%FD%Number_Per_Episode = name%SD%Number_Per_Episode
    name%FD%Number_Channels    = NumEnergyChannels
    Allocate ( name%FD%Fluence(name%FD%Number_Channels,name%FD%Number_Per_Episode) )
  End Procedure Allocate_Normal_GLE
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Subroutine to Deallocate Normal GLE for iteration
!****************************************************************************************************
!
  Module Procedure Deallocate_Normal_GLE
    Deallocate ( name%SD%J0 )
    Deallocate ( name%SD%R0 )
    Deallocate ( name%SD%Gamma1 )
    Deallocate ( name%SD%Gamma2 )
    Deallocate ( name%FD%Fluence )
  End Procedure Deallocate_Normal_GLE
!
End Submodule normal_gle_data_smod
