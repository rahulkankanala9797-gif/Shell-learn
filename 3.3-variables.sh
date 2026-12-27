#!/bin/bash

Start_time=$(date +%s)
echo "Script start time of execution: $Start_time"

sleep =10

End_time=$(date +%s)
echo "Script end time of execution: $End_time"

Total_time=$(($End_time-$Start_time))
echo "Total time taken: $Total_time"