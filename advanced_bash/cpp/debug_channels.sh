#!/bin/bash

exec 3> debug.log

echo -e "Starting application on...\t$(date)" >&3

./myApp > output.log 2> >(tee error.log >&3)

echo -e "Application finished on...\t$(date)" >&3

exec 3>&-
