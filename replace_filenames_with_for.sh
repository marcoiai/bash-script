#!/bin/sh
# This comand is not a script, is a reference, could become, but it's here just for future help
for n in $(ls); do cp $n ${n:7:3}png; done

