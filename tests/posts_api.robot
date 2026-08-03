*** Settings ***
Documentation    API tests for the /posts endpoint
Resource    resources/common.robot
Suite Setup    Initialize Session

*** Test Cases ***
GET posts list
    ${resp}=    GET On Session    gorest    /posts    headers=${HEADERS}
    Status Should Be    200    ${resp}
    ${body}=    Evaluate    __import__('json').loads("""${resp.text}""")
    ${length}=    Evaluate    len(__import__('json').loads("""${resp.text}"""))
    Should Be Equal As Integers    ${length}    10
    ${first_post}=    Evaluate    __import__('json').loads("""${resp.text}""")[0]
    Should Not Be Empty    ${first_post['title']}
    Should Not Be Empty    ${first_post['body']}
    Should Be True    ${first_post['user_id']} > 0
