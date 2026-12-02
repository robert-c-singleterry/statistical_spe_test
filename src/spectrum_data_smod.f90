Submodule ( spectrum_data_mod ) spectrum_data_smod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
!
!****************************************************************************************************
!
  Module Procedure Allocate_Spectrum_Data
     Success = .false.
     Allocate ( SD%J0    (SD%Number_Per_Episode), source=0.0_rkind )
     Allocate ( SD%R0    (SD%Number_Per_Episode), source=0.0_rkind )
     Allocate ( SD%Gamma1(SD%Number_Per_Episode), source=0.0_rkind )
     Allocate ( SD%Gamma2(SD%Number_Per_Episode), source=0.0_rkind )
     Success = .true.
  End Procedure Allocate_Spectrum_Data
!
  Module Procedure Deallocate_Spectrum_Data
     Success = .false.
     Deallocate ( SD%J0     )
     Deallocate ( SD%R0     )
     Deallocate ( SD%Gamma1 )
     Deallocate ( SD%Gamma2 )
     Success = .true.
  End Procedure Deallocate_Spectrum_Data
!
!****************************************************************************************************
! Set values array/element
!****************************************************************************************************
!
  Module Procedure set_Number_Per_Episode
      Success = .false.
      SD%Number_Per_Episode = num
      Success = .true.
  End Procedure set_Number_Per_Episode
!
  Module Procedure set_J0_array
      Success = .false.
      If ( Size(array) .ne. SD%Number_Per_Episode ) Then
         Write ( *, '(a,i10)' ) 'set_J0_array: size of input array not equal to Number_Per_Episode but is ', Size(array)
         Return
      Else
         SD%J0 = array
      End If
      Success = .true.
  End Procedure set_J0_array
!
  Module Procedure set_J0_element
     Success = .false.
     If ( (index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Write ( *, '(a,i10)' ) 'set_J0_element: input index not between 1 and Number_Per_Episode but is ', index
        Return
     Else
        SD%J0(index) = element
     End If
     Success = .true.
  End Procedure set_J0_element
!
  Module Procedure set_R0_array
      Success = .false.
      If ( Size(array) .ne. SD%Number_Per_Episode ) Then
         Write ( *, '(a,i10)' ) 'set_R0_array: size of input array not equal to Number_Per_Episode but is ', Size(array)
         Return
      Else
         SD%R0 = array
      End If
      Success = .true.
  End Procedure set_R0_array
!
  Module Procedure set_R0_element
     Success = .false.
     If ( (index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Write ( *, '(a,i10)' ) 'set_R0_element: input index not between 1 and Number_Per_Episode but is ', index
        Return
     Else
        SD%R0(index) = element
     End If
     Success = .true.
  End Procedure set_R0_element
!
  Module Procedure set_Gamma1_array
      Success = .false.
      If ( Size(array) .ne. SD%Number_Per_Episode ) Then
         Write ( *, '(a,i10)' ) 'set_Gamma1_array: size of input array not equal to Number_Per_Episode but is ', Size(array)
         Return
      Else
         SD%Gamma1 = array
      End If
      Success = .true.
  End Procedure set_Gamma1_array
!
  Module Procedure set_Gamma1_element
     Success = .false.
     If ( (index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Write ( *, '(a,i10)' ) 'set_Gamma1_element: input index not between 1 and Number_Per_Episode but is ', index
        Return
     Else
        SD%Gamma1(index) = element
     End If
     Success = .true.
  End Procedure set_Gamma1_element
!
  Module Procedure set_Gamma2_array
      Success = .false.
      If ( Size(array) .ne. SD%Number_Per_Episode ) Then
         Write ( *, '(a,i10)' ) 'set_Gamma2_array: size of input array not equal to Number_Per_Episode but is ', Size(array)
         Return
      Else
         SD%Gamma2 = array
      End If
      Success = .true.
  End Procedure set_Gamma2_array
!
  Module Procedure set_Gamma2_element
     Success = .false.
     If ( (index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Write ( *, '(a,i10)' ) 'set_Gamma2_element: input index not between 1 and Number_Per_Episode but is ', index
        Return
     Else
        SD%Gamma2(index) = element
     End If
     Success = .true.
  End Procedure set_Gamma2_element
!
!****************************************************************************************************
! get values array/element
!****************************************************************************************************
!
  Module Procedure get_Number_Per_Episode
     num = SD%Number_Per_Episode
  End Procedure get_Number_Per_Episode
!
  Module Procedure get_J0_array
     Allocate ( array(SD%Number_Per_Episode), source=SD%J0 )
  End Procedure get_J0_array
!
  Module Procedure get_J0_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Error Stop ""
     Else
        element = SD%J0(index)
     End If
  End Procedure get_J0_element
!
  Module Procedure get_Gamma1_array
     Allocate ( array(SD%Number_Per_Episode), source=SD%Gamma1 )
  End Procedure get_Gamma1_array
!
  Module Procedure get_Gamma1_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Error Stop ""
     Else
        element = SD%Gamma1(index)
     End If
  End Procedure get_Gamma1_element
!
  Module Procedure get_Gamma2_array
     Allocate ( array(SD%Number_Per_Episode), source=SD%Gamma2 )
  End Procedure get_Gamma2_array
!
  Module Procedure get_Gamma2_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Error Stop ""
     Else
        element = SD%Gamma2(index)
     End If
  End Procedure get_Gamma2_element
!
  Module Procedure get_R0_array
     Allocate ( array(SD%Number_Per_Episode), source=SD%R0 )
  End Procedure get_R0_array
!
  Module Procedure get_R0_element
     If ( ( index .lt. 1 )  .or.  ( index .gt. SD%Number_Per_Episode ) ) Then
        Error Stop ""
     Else
        element = SD%R0(index)
     End If
  End Procedure get_R0_element
!
!****************************************************************************************************
! End of submodule
!****************************************************************************************************
!
End Submodule spectrum_data_smod
