#!/bin/bash

# Define the start and end values
start=1000000
end=64000000
step=2

echo "N,CPU Iterations,CPU Err,CPU Time,GPU Iterations,GPU Err,GPU Time,GPU Stream Iterations,GPU Stream Err,GPU Stream Time"
# Loop over the range and run the BiCGSTAB algorithm
for (( n=$start; n<=$end; n*=$step ))
do
    # echo "Running BiCGSTAB for n=$n"
    # Replace the following line with the actual command to run BiCGSTAB
    ./bicgstab_clean $n
done