#!/bin/bash

end=18:00

now=$(date +%H:%M)

now_sec=$(date +%s)
end_sec=$(date -d "$end" +%s)

if [ $now_sec -ge $end_sec ]; then
  echo "Current time: $now. Work day is over."
else
  diff=$(( end_sec - now_sec ))
  hours=$(( diff / 3600 ))
  minutes=$(( (diff % 3600) / 60 ))
  echo "Current time: $now. Work day ends after $hours hours and $minutes minutes."
fi
