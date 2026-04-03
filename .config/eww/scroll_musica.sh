#!/bin/bash
zscroll -l 20 \
        -d 0.2 \
        -p "   " \
        -u true \
        "playerctl metadata --format '{{title}}'"