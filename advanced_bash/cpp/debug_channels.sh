#!/bin/bash

exec 3> debug.log

debug() {
    echo -e "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >&3
}

debug "Starting application on..."

start_time=$(date +%s%3N)
./myApp > output.log 2> >(tee error.log >&3)

end_time=$(date +%s%3N)
duration=$((end_time - start_time))
debug "Duration: ${duration} ms"

debug "Application finished on..."

exec 3>&-
