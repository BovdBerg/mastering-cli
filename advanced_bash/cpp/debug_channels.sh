#!/bin/bash

exec 3> debug.log

echo -e "Starting application on...\t$(date)" >&3

start_time=$(date +%s%3N)
./myApp > output.log 2> >(tee error.log >&3)

end_time=$(date +%s%3N)
duration=$((end_time - start_time))
echo "Duration: ${duration} ms" >&3

echo -e "Application finished on...\t$(date)" >&3

exec 3>&-
