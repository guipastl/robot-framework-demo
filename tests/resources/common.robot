*** Settings ***
Documentation    Shared session and headers for API testing
Library    RequestsLibrary
Library    Collections
Library    String
Variables    ../../variables.py

*** Keywords ***
Initialize Session
    ${headers}=    Create Dictionary    Authorization=Bearer ${ACCESS_TOKEN}
    Create Session    gorest    ${BASE_URL}    disable_warnings=1
    Set Suite Variable    ${HEADERS}    ${headers}
