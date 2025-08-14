#!/bin/bash



#This script is going to send a mail alert when disk usage is more 

FU=$(df -H | egrep -v "Filesystem|tmpfs" | grep "nvme0n1p1" | awk '{print $5}' | tr -d "%" )

TH=48

TO='abhivishwakarma112107@gmail.com'

#using if statment for the work 

if [[ $FU -ge $TH ]]
then 
echo " Warning!, disk space is low - $FU % " | mail -s "Warning! disk space is low" $TO
else
echo "all good "
fi


