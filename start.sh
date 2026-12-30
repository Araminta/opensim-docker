#!/bin/sh
set -e

cd /opt/opensim/bin

screen -dmS robust dotnet Robust.dll -inifile=Robust.HG.ini
sleep 5
screen -L -Logfile /tmp/opensim-screen.log \
    -dmS opensim dotnet OpenSim.dll

exec tail -f /dev/null