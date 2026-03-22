#!/bin/bash

 # this app is monitored by datadog agent


export DD_API_KEY=f975ae11ff5a239606b087fcf01b9d08

export DD_SITE="datadoghq.com"
export DD_HOSTNAME="ubuntu"

echo"Run/install the datadog agent"

bash -c "$(curl -L https://install.datadoghq.com/scripts/install_script_agent7.sh)"

echo "verify agent is running"

sudo systemctl status datadog-agent

