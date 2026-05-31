*** Settings ***

Resource    ../../resources/SIPKeywords.resource

*** Variables ***

${SERVER}      10.10.10.100
${SCENARIO}    ../../scenarios/basic_call/uac.xml

*** Test Cases ***

Verify Basic SIP Call

    Execute SIP Scenario
    ...    ${SERVER}
    ...    ${SCENARIO}
    ...    1
    ...    1