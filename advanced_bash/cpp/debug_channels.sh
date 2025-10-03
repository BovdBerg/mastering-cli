exec 3> debug.log

echo -e "Starting application on...\t$(date)" >&3
./myApp 1> output.log 2> error.log
echo -e "Application finished on...\t$(date)" >&3

exec 3>&-
