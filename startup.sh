#!/usr/bin/env bash
BASEDIR=/nobackup/cloudModels/fast25-artifact
source $BASEDIR/.env/bin/activate
touch $BASEDIR/logfile
pushd $BASEDIR
streamlit run explorer_st.py >> $BASEDIR/logfile 2>&1 

# Crontab entry: @reboot /usr/bin/bash /nobackup/cloudModels/fast25-artifact/startup.sh
