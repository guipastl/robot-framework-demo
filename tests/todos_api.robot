*** Settings ***
Documentation    API tests for the /todos endpoint
Resource    resources/common.robot
Suite Setup    Initialize Session

*** Test Cases ***
GET todos list
    ${resp}=    GET On Session    gorest    /todos    headers=${HEADERS}
    Status Should Be    200    ${resp}
    ${body}=    Evaluate    __import__('json').loads("""${resp.text}""")
    ${length}=    Evaluate    len(__import__('json').loads("""${resp.text}"""))
    Should Be Equal As Integers    ${length}    10
    ${first_todo}=    Evaluate    __import__('json').loads("""${resp.text}""")[0]
    Should Not Be Empty    ${first_todo['title']}
    Should Be True    ${first_todo['user_id']} > 0
    Should Not Be Empty    ${first_todo['status']}
