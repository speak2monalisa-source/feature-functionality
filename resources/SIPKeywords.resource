*** Settings ***
Library    ../libraries/SIPLibrary.py
Library    ../libraries/ConfigReader.py

*** Keywords ***

Execute SIP Scenario
    [Arguments]    ${ip}
    ...            ${scenario}
    ...            ${rate}
    ...            ${calls}

    ${result}=    Run Sipp
    ...    ${ip}
    ...    ${scenario}
    ...    rate=${rate}
    ...    calls=${calls}

    Log    ${result}