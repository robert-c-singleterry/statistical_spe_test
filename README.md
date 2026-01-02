# Description

This project impliments the test for a statistical SPE model by

A solar proton fluence model based on ground level enhancement observations; J. Space Weather Space Climnate, Vol. 8, Number A04, 2018; Osku Raukunen, Rami Vainio, Allan Tylka, William Dietrich, Peirs Jiggens, Daniel Heynderickx, Mark Deirckxsens, Norma Crosby, Urs Ganse, Robert Slipola

Known inputs and known outputs are used.  This cannot be used to generate a specific SPE based on input.  Three files are needed to impliment this model.  This testing algorithm is very complex and many details will not be given here.  See the statistical_spe project for a simplier view of the algorithm.

This projects is highly incomplete to make OOP compatible.  See the left to do section below.

# Objects Created

Objects created

Public functions

Public suborutines

Public data

# Use

To complex for enumeration here.  See the statistical_spe project for futher details.

# Called Objects

Not complete

# Testing

Set inputs and set outputs. Highly incomplete.

# Left to do

1. move all data and procedures to private in all modules and create accessors when needed
2. move all file names to Data and make them inputs to the code by CLAD or by input file
3. create a single module that inputs the file names and active/quite days and outputs the fluences for a single confidence interval
4. major upgrade to current OOP practices
