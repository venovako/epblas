#!/bin/sh
# !!! has to be run from this directory !!!
cd ../../libpvn/src
gmake COMPILER=clang COMPILER_PREFIX=$2 COMPILER_SUFFIX=$3 NDEBUG=3 SAFE=SV2,NRM OPENMP=0 clean
gmake COMPILER=clang COMPILER_PREFIX=$2 COMPILER_SUFFIX=$3 NDEBUG=3 SAFE=SV2,NRM OPENMP=0 -j
cd ../../epblas/src
gmake IEEE=$1 clean
gmake IEEE=$1 -j test
cd ../var
