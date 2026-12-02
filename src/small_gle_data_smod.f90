Submodule ( small_gle_data_mod ) small_gle_data_smod
!
  Use kind_parameters_mod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to Allocate Small GLE 
! Spectral Parameters J0, R0, Gamma1, Gamma2 allocated to total number per episode
! Fluence allocated to number of channels and total number per spisode
!****************************************************************************************************
!
  Module Procedure Allocate_Small_GLE
     Success = .false.
     If ( .not. name%SD%Allocate_Spectrum_Data() ) Then
        Write ( *, '(a)' ) 'SML - Allocate_Small_GLE: SD%Allocate_Spectrum_Data failed'
        Return
     End If
     If ( .not. name%FD%Allocate_Fluence_Data ( NumEnergyChannels, name%SD%get_Number_Per_Episode() ) ) Then
        Write ( *, '(a)' ) 'SML - Allocate_Small_GLE: FD%Allocate_Fluence_Data failed'
        Return
     End If
     Success = .true.
  End Procedure Allocate_Small_GLE
!
!====================================================================================================
!
!****************************************************************************************************
! Subroutine to Deallocate Small GLE for iteration
!****************************************************************************************************
!
  Module Procedure Deallocate_Small_GLE
     Success = .false.
     If ( .not. name%SD%Deallocate_Spectrum_Data() ) Then
        Write ( *, '(a)' ) 'SML - Deallocate_Small_GLE: SD%Deallocate_Spectrum_Data failed'
        Return
     End If
     If ( .not. name%FD%Deallocate_Fluence_Data() ) Then
        Write ( *, '(a)' ) 'SML - Deallocate_Small_GLE: SD%Deallocate_Fluence_Data failed'
        Return
     End If
     Success = .true.
  End Procedure Deallocate_Small_GLE
!
!====================================================================================================
!
  Module Procedure set_SD_Number_Per_Episode
  Success = .false.
  If ( .not. name%SD%set_Number_Per_Episode ( val ) ) Then
     Write ( *, '(a)' ) 'SML - set_SD_Number_Per_Episode: SD%set_Number_Per_Episode failed'
     Return
  End If
  Success = .true.
  End Procedure set_SD_Number_Per_Episode
!
  Module Procedure set_SD_J0_array
     Integer(KIND=ikind) :: i
     Success = .false.
     Do i = 1, name%SD%get_Number_Per_Episode()
        If ( .not. name%SD%set_J0 ( i, array(i) ) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_J0_array: set_SD_J0 failed on episode ', i
           Return
        End If
     End Do
     Success = .true.
  End Procedure set_SD_J0_array
!
  Module Procedure set_SD_J0_element
     Success = .false.
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Write ( *, '(a)' ) 'SML - set_SD_J0_element: index is not between 1 and SD%get_Number_Per_Episode'
        Return
     Else
        If ( .not. name%SD%set_J0(index,element) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_J0_element: set_SD_J0 failed at index ', index
           Return
        End If
     End If
     Success = .true.
  End Procedure set_SD_J0_element
!
  Module Procedure set_SD_R0_array
     Integer(KIND=ikind) :: i
     Success = .false.
     Do i = 1, name%SD%get_Number_Per_Episode()
        If ( .not. name%SD%set_R0 ( i, array(i) ) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_R0_array: set_SD_R0 failed on episode ', i
           Return
        End If
     End Do
     Success = .true.
  End Procedure set_SD_R0_array
!
  Module Procedure set_SD_R0_element
     Success = .false.
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Write ( *, '(a)' ) 'SML - set_SD_R0_element: index is not between 1 and SD%get_Number_Per_Episode'
        Return
     Else
        If ( .not. name%SD%set_R0(index,element) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_R0_element: set_SD_R0 failed at index ', index
           Return
        End If
     End If
     Success = .true.
  End Procedure set_SD_R0_element
!
  Module Procedure set_SD_Gamma1_array
     Integer(KIND=ikind) :: i
     Success = .false.
     Do i = 1, name%SD%get_Number_Per_Episode()
        If ( .not. name%SD%set_Gamma1 ( i, array(i) ) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_Gamma1_array: set_SD_Gamma1 failed on episode ', i
           Return
        End If
     End Do
     Success = .true.
  End Procedure set_SD_Gamma1_array
!
  Module Procedure set_SD_Gamma1_element
     Success = .false.
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Write ( *, '(a)' ) 'SML - set_SD_Gamma1_element: index is not between 1 and SD%get_Number_Per_Episode'
        Return
     Else
        If ( .not. name%SD%set_Gamma1(index,element) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_Gamma1_element: set_SD_Gamma1 failed at index ', index
           Return
        End If
     End If
     Success = .true.
  End Procedure set_SD_Gamma1_element
!
  Module Procedure set_SD_Gamma2_array
     Integer(KIND=ikind) :: i
     Success = .false.
     Do i = 1, name%SD%get_Number_Per_Episode()
        If ( .not. name%SD%set_Gamma2 ( i, array(i) ) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_Gamma2_array: set_SD_Gamma2 failed on episode ', i
           Return
        End If
     End Do
     Success = .true.
  End Procedure set_SD_Gamma2_array
!
  Module Procedure set_SD_Gamma2_element
     Success = .false.
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Write ( *, '(a)' ) 'SML - set_SD_Gamma2_element: index is not between 1 and SD%get_Number_Per_Episode'
        Return
     Else
        If ( .not. name%SD%set_Gamma2(index,element) ) Then
           Write ( *, '(a,i10)' ) 'SML - set_SD_Gamma2_element: set_SD_Gamma2 failed at index ', index
           Return
        End If
     End If
     Success = .true.
  End Procedure set_SD_Gamma2_element
!
!====================================================================================================
!
  Module Procedure get_SD_Number_Per_Episode
     num = name%SD%get_Number_Per_Episode()
  End Procedure get_SD_Number_Per_Episode
!
  Module Procedure get_SD_J0_array
     Allocate ( array(name%SD%get_Number_Per_Episode()), source=name%SD%get_J0() )
  End Procedure get_SD_J0_array
!
  Module Procedure get_SD_J0_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Error Stop "get_SD_J0_element: index is not between 1 and SD%get_Number_Per_Episode"
     Else
        element = name%SD%get_J0(index)
     End If
  End Procedure get_SD_J0_element
!
  Module Procedure get_SD_R0_array
     Allocate ( array(name%SD%get_Number_Per_Episode()), source=name%SD%get_r0() )
  End Procedure get_SD_R0_array
!
  Module Procedure get_SD_R0_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Error Stop "get_SD_R0_element: index is not between 1 and SD%get_Number_Per_Episode"
     Else
        element = name%SD%get_R0(index)
     End If
  End Procedure get_SD_R0_element
!
  Module Procedure get_SD_Gamma1_array
     Allocate ( array(name%SD%get_Number_Per_Episode()), source=name%SD%get_Gamma1() )
  End Procedure get_SD_Gamma1_array
!
  Module Procedure get_SD_Gamma1_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Error Stop "SML - get_SD_Gamma1_element: index is not between 1 and SD%get_Number_Per_Episode"
     Else
        element = name%SD%get_Gamma1(index)
     End If
  End Procedure get_SD_Gamma1_element
!
  Module Procedure get_SD_Gamma2_array
     Allocate ( array(name%SD%get_Number_Per_Episode()), source=name%SD%get_Gamma2() )
  End Procedure get_SD_Gamma2_array
!
  Module Procedure get_SD_Gamma2_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. name%SD%get_Number_Per_Episode() ) ) Then
        Error Stop "SML - get_SD_Gamma2_element: index is not between 1 and SD%get_Number_Per_Episode"
     Else
        element = name%SD%get_Gamma2(index)
     End If
  End Procedure get_SD_Gamma2_element
!
!====================================================================================================
!
  Module Procedure set_FD_Fluence
     Success = .false.
     If ( .not. name%FD%set_Fluence( idx1, idx2, val ) ) Then
        Write ( *, '(a)' ) 'SML - set_FD_Fluence: FD%set_Fluence failed'
        Return
     End If
  End Procedure set_FD_Fluence
!
  Module Procedure get_FD_Fluence_array
     Allocate ( array(name%FD%get_Number_Channels(),name%FD%get_Number_Per_Episode()), source=name%FD%get_Fluence() )
  End Procedure get_FD_Fluence_array
!
  Module Procedure get_FD_Fluence_by_channel_number
     If ( ( idx .lt. 1 )  .or.  ( idx .gt. name%FD%get_Number_Channels()) ) Then
        Error Stop "SML - get_FD_Fluence_by_channel_number: input index not between 1 and Number_Channels"
     Else
        Allocate ( array(name%FD%get_Number_Per_Episode()), source=name%FD%get_Fluence_by_channel_number(idx) )
     End If
  End Procedure get_FD_Fluence_by_channel_number
!
  Module Procedure get_FD_Fluence_element
     If ( (idx1 .lt. 1 )  .or.  ( idx1 .gt. name%FD%get_Number_Channels() ) ) Then
        Error Stop "SML - get_FD_Fluence_element: input index 2 not between 1 and Number_Channels"
     Else
        If ( (idx2 .lt. 1 )  .or.  ( idx2 .gt. name%FD%get_Number_Per_Episode() ) ) Then
           Error Stop "SML - get_FD_Fluence_element: input index 1 not between 1 and Number_Per_Episode"
        Else
           element = name%FD%get_Fluence(idx1,idx2)
        End If
     End If
  End Procedure get_FD_Fluence_element
!
  Module Procedure get_FD_Number_Per_Episode
     num = name%FD%get_Number_Per_Episode()
  End Procedure get_FD_Number_Per_Episode
!
  Module Procedure get_FD_Number_Channels
     num = name%FD%get_Number_Channels()
  End Procedure get_FD_Number_Channels
!
!====================================================================================================
!
!****************************************************************************************************
! Function to determine the number of Small GLE's
! Satisfies: 8/67 ~ 11.9% of the total number of GLEs are assumed to be small.
!****************************************************************************************************
!
  Module Procedure get_Number_Small_GLE
     res = Int ( Real(N,rkind) * 8.0_rkind / 67.0_rkind, ikind )
  End Procedure get_Number_Small_GLE
!
End Submodule small_gle_data_smod
