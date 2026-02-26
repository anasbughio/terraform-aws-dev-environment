add-content -path c:/users/anas/.ssh/config -value @'

Host ${hostname}
    Hostname ${hostname}
    User ${user}
    IdentifyFile ${identifyfile}
'@