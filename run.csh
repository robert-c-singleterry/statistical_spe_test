#!/bin/csh
#
echo "Running test for 6 3 100000"
fpm test  -- 6 3 100000 "Data/channel_energies.dat" "Data/spe_energy.dat" "Data/CI.dat" >& out.log
foreach file ( `ls -1 Out` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    echo "End Differences"
    rm $file
    echo
end
#
