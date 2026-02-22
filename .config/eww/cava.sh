#!/bin/bash
dict="▂▃▄▅▆▇█"

config_file="/tmp/eww_cava_config"
cat <<EOF > $config_file
[general]
framerate = 60
bars = 18
sensitivity = 100
[output]
channels = mono
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

cava -p $config_file | while read line; do 
    echo $line | awk -F ';' -v dict="$dict" '{
        res=""
        for(i=1;i<=NF-1; i++){
            res = res substr(dict, $i+1, 1)
            }
        print res
    }'
done