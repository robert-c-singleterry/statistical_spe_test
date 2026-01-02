Submodule ( esp_gle_data_mod ) esp_gle_data_smod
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
! Subroutine to Allocate ESP GLE 
! Spectral Parameters J0, R0, Gamma1, Gamma2 allocated to total number per episode
! Fluence allocated to number of channels and total number per spisode
!****************************************************************************************************
!
  Module Procedure Allocate_ESP_GLE
    Allocate ( name%SD%J0    (name%SD%Number_Per_Episode) )
    Allocate ( name%SD%R0    (name%SD%Number_Per_Episode) )
    Allocate ( name%SD%Gamma1(name%SD%Number_Per_Episode) )
    Allocate ( name%SD%Gamma2(name%SD%Number_Per_Episode) )
    name%FD%Number_Per_Episode = name%SD%Number_Per_Episode
    name%FD%Number_Channels    = NumEnergyChannels
    Allocate ( name%FD%Fluence(name%FD%Number_Channels,name%FD%Number_Per_Episode) )
  End Procedure Allocate_ESP_GLE
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Subroutine to Deallocate ESP GLE's for iteration
!****************************************************************************************************
!
  Module Procedure Deallocate_ESP_GLE
    Deallocate ( name%SD%J0 )
    Deallocate ( name%SD%R0 )
    Deallocate ( name%SD%Gamma1 )
    Deallocate ( name%SD%Gamma2 )
    Deallocate ( name%FD%Fluence )
  End Procedure Deallocate_ESP_GLE
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
!****************************************************************************************************
! Function to determine the number of ESP GLE's
! Satisfies: 6/54 ~ 11.1% of the remaining (non-small) GLEs are assumed to have an ESP component.
!****************************************************************************************************
!
  Module Procedure Number_ESP_GLE
    res = Int ( Real(N) * 6.0_rkind / 54.0_rkind )
  End Procedure Number_ESP_GLE
!
End Submodule esp_gle_data_smod
