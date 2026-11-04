#!/bin/bash
iostat -c 2 disk0 | tail -n 1 | awk '{
  usage = sprintf("%.0f", 100-$6) + 0
  color = usage < 30 ? "green" : (usage < 80 ? "yellow" : "red")
  printf "#[fg=black,bg=%s]CPU%3.0f%%", color, usage
}'
