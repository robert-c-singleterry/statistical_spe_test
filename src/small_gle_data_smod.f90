Submodule ( small_gle_data_mod ) small_gle_data_smod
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
! Subroutine to Allocate Small GLE 
! Spectral Parameters J0, R0, Gamma1, Gamma2 allocated to total number per episode
! Fluence allocated to number of channels and total number per spisode
!****************************************************************************************************
!
  Module Procedure Allocate_Small_GLE
    Allocate ( name%SD%J0    (name%SD%Number_Per_Episode) )
    Allocate ( name%SD%R0    (name%SD%Number_Per_Episode) )
    Allocate ( name%SD%Gamma1(name%SD%Number_Per_Episode) )
    Allocate ( name%SD%Gamma2(name%SD%Number_Per_Episode) )
    name%FD%Number_Per_Episode = name%SD%Number_Per_Episode
    name%FD%Number_Channels    = NumEnergyChannels
    Allocate ( name%FD%Fluence(name%FD%Number_Channels,name%FD%Number_Per_Episode) )
  End Procedure Allocate_Small_GLE
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Subroutine to Deallocate Small GLE for iteration
!****************************************************************************************************
!
  Module Procedure Deallocate_Small_GLE
    Deallocate ( name%SD%J0 )
    Deallocate ( name%SD%R0 )
    Deallocate ( name%SD%Gamma1 )
    Deallocate ( name%SD%Gamma2 )
    Deallocate ( name%FD%Fluence )
  End Procedure Deallocate_Small_GLE
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Function to determine the number of Small GLE's
! Satisfies: 8/67 ~ 11.9% of the total number of GLEs are assumed to be small.
!****************************************************************************************************
!
  Module Procedure Number_Small_GLE
    res = Int ( Real(N) * 8.0_rkind / 67.0_rkind )
  End Procedure Number_Small_GLE
!
End Submodule small_gle_data_smod
