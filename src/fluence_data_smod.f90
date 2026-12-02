Submodule ( fluence_data_mod ) fluence_data_smod
!
  Implicit None
!
Contains
!
  Module Procedure Allocate_Fluence_Data
     Success = .false.
     FD%Number_Channels    = NumEnergyChannels
     FD%Number_Per_Episode = NumPerEpisode
     Allocate ( FD%Fluence(FD%Number_Channels,FD%Number_Per_Episode) )
     Success = .true.
  End Procedure Allocate_Fluence_Data
!
  Module Procedure Deallocate_Fluence_Data
     Success = .false.
     Deallocate ( FD%Fluence )
     Success = .true.
  End Procedure Deallocate_Fluence_Data
!
  Module Procedure set_Fluence
     Success = .false.
     If ( (idx1 .lt. 1 )  .or.  ( idx1 .gt. FD%Number_Channels ) ) Then
        Write ( *, '(a)' ) 'set_Fluence: input index 2 is not between 1 and Number of SPEs per episode'
        Return
     Else
        If ( (idx2 .lt. 1 )  .or.  ( idx2 .gt. FD%Number_Per_Episode ) ) Then
           Write ( *, '(a)' ) 'set_Fluence: input index 1 is not between 1 and the number of channels'
           Return
        Else
           FD%Fluence ( idx1, idx2 ) = val
        End If
     End If
     Success = .true.
  End Procedure set_Fluence
!
  Module Procedure get_Number_Per_Episode
     num = FD%Number_Per_Episode
  End Procedure get_Number_Per_Episode
!
  Module Procedure get_Number_Channels
     num = FD%Number_Channels
  End Procedure get_Number_Channels
!
  Module Procedure get_Fluence_array
     array = FD%Fluence
  End Procedure get_Fluence_array
!
  Module Procedure get_Fluence_by_channel_number
     array = FD%Fluence(idx,:)
  End Procedure get_Fluence_by_channel_number
!
  Module Procedure get_Fluence_by_episode
     array = FD%Fluence(:,idx)
  End Procedure get_Fluence_by_episode
!
  Module Procedure get_Fluence_element
     If ( (idx1 .lt. 1 )  .or.  ( idx1 .gt. FD%Number_Channels ) ) Then
        Error Stop "get_Fluence_element: input index 2 is not between 1 and Number of SPEs per episode"
     Else
        If ( (idx2 .lt. 1 )  .or.  ( idx2 .gt. FD%Number_Per_Episode ) ) Then
           Error Stop "get_Fluence_element: input index 1 is not between 1 and the number of channels"
        Else
           element = FD%Fluence(idx1,idx2)
        End If
     End If
  End Procedure get_Fluence_element
!
End Submodule fluence_data_smod
