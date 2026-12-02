# Description

This project impliments the test for a statistical SPE model by

A solar proton fluence model based on ground level enhancement observations; J. Space Weather Space Climnate, Vol. 8, Number A04, 2018; Osku Raukunen, Rami Vainio, Allan Tylka, William Dietrich, Peirs Jiggens, Daniel Heynderickx, Mark Deirckxsens, Norma Crosby, Urs Ganse, Robert Slipola

Known inputs and known outputs are used.  This cannot be used to generate a specific SPE based on input.  Three files are needed to impliment this model.  This testing algorithm is very complex and many details will not be given here.  See the statistical_spe project for a simplier view of the algorithm.


# Objects Created

Objects created
- statistical_spe_data_mod

Public functions
- Statisical_SPE ( ta, tq, Max_History, CEFILE, SEFILE, CIFILE )
   * ta          - ikind: the active years for the 1 or 2-component models
   * tq          - ikind: the quite years for the 2-component model
   * Max_History - ikind: the number of Monte Carlo histories used
   * CEFILE      - char: the name of the complete file name for the channel energies
   * SEFILE      - char: the name of the complete file name for the OLTARIS SPE energies
   * CIFILE      - char: the name of the complete file name for the confidence interval values to predict
   * Result      - log: a flag that is .true. if successful and .false. if not

Public subroutines
- none

Public data
- none

# Use

```fortran
Use kind_parameters_mod
Use statisical_spe_data_mod
!
Integer(KIND=ikind)          :: ta, tq, Max_History
Character(LEN=1024)          :: CEFILE, SEFILE, CIFILE
Type ( Statisical_SPE_Data ) :: SSD
!
! Create ta, tq, Max_History, CEFILE, SEFILE, and CIFILE
!
If ( .not. SSD%Statistical_SPE ( ta, tq, Max_History, CEFILE, SEFILE, CIFILE ) ) Then
   Wrror Stop "Statistical_SPE failed"
End If
```

# Called Objects

- kind_parameters_mod
- band_function_data_mod
- box_muller_data_mod
- interpolation_data_mod
- rigidity_data_mod
- sort_data_mod
- log_distribution_data_mod
- poisson_distribution_data_mod

# Testing

Checked against the reference article.

# Left to do

1. TBD
