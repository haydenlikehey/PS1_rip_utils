#!/bin/sh

# Object of this here script is to just do all the work of ripping and converting PS1 discs
# It needs one arg and "errors" if more or less are received
if [[ $# != 1 ]] then
    echo "Only 1 (one) arg needed."
    echo "Arg needs to be name of the game on disc."
else

cdrdao read-cd --read-raw --datafile "${1}.bin" --device /dev/cdrom --driver generic-mmc-raw "${1}.toc" &&
toc2cue -s -C "${1}.bin2" "${1}.toc" "${1}.cue" &&
chdman createcd -i "${1}.cue" -o "${1}.chd"

fi