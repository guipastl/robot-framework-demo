*** Settings ***
Documentation    API tests for the /users endpoint
Resource    resources/common.robot
Suite Setup    Initialize Session

*** Variables ***
${INITIAL_USER_ID}    ${EMPTY}
${CREATED_USER_ID}    ${EMPTY}
${NEW_NAME}    ${EMPTY}
${NEW_EMAIL}    ${EMPTY}

*** Test Cases ***
GET users list
    ${resp}=    GET On Session    gorest    /users    headers=${HEADERS}
    Status Should Be    200    ${resp}
    ${body}=    Set Variable    ${resp.json()}
    ${length}=    Evaluate    len(${body})
    Should Be Equal As Integers    ${length}    10
    ${first_user}=    Set Variable    ${body[0]}
    Should Not Be Empty    ${first_user['name']}
    Should Not Be Empty    ${first_user['email']}
    Should Not Be Empty    ${first_user['gender']}
    Should Not Be Empty    ${first_user['status']}
    Set Suite Variable    ${INITIAL_USER_ID}    ${first_user['id']}

GET users by id
    ${resp}=    GET On Session    gorest    /users/${INITIAL_USER_ID}    headers=${HEADERS}
    Status Should Be    200    ${resp}
    ${user}=    Set Variable    ${resp.json()}
    Should Not Be Empty    ${user['name']}
    Should Not Be Empty    ${user['email']}
    Should Not Be Empty    ${user['gender']}
    Should Not Be Empty    ${user['status']}

GET users invalid id
    ${resp}=    GET On Session    gorest    /users/abc123    headers=${HEADERS}    expected_status=404
    Status Should Be    404    ${resp}
    Should Be Equal    ${resp.json()['message']}    Resource not found

POST users
    ${random_suffix}=    Generate Random String    8    [LETTERS]
    ${new_name}=    Set Variable    Robot ${random_suffix}
    ${new_email}=    Set Variable    robot.${random_suffix}@example.com
    Set Suite Variable    ${NEW_NAME}    ${new_name}
    Set Suite Variable    ${NEW_EMAIL}    ${new_email}
    ${payload}=    Create Dictionary    name=${new_name}    email=${new_email}    gender=male    status=active
    ${resp}=    POST On Session    gorest    /users    headers=${HEADERS}    json=${payload}
    Status Should Be    201    ${resp}
    ${created_user}=    Set Variable    ${resp.json()}
    Should Be Equal    ${created_user['name']}    ${new_name}
    Should Be Equal    ${created_user['email']}    ${new_email}
    Should Be Equal    ${created_user['gender']}    male
    Should Be Equal    ${created_user['status']}    active
    Set Suite Variable    ${CREATED_USER_ID}    ${created_user['id']}

POST users blank name
    ${payload}=    Create Dictionary    email=robot.blank@example.com    gender=male    status=active
    ${resp}=    POST On Session    gorest    /users    headers=${HEADERS}    json=${payload}    expected_status=422
    Status Should Be    422    ${resp}
    ${errors}=    Set Variable    ${resp.json()}
    ${first_error}=    Set Variable    ${errors[0]}
    Should Be Equal    ${first_error['field']}    name
    Should Be Equal    ${first_error['message']}    can't be blank

POST users blank email
    ${payload}=    Create Dictionary    name=Robot Blank Email    gender=male    status=active
    ${resp}=    POST On Session    gorest    /users    headers=${HEADERS}    json=${payload}    expected_status=422
    Status Should Be    422    ${resp}
    ${errors}=    Set Variable    ${resp.json()}
    ${first_error}=    Set Variable    ${errors[0]}
    Should Be Equal    ${first_error['field']}    email
    Should Be Equal    ${first_error['message']}    can't be blank

PUT users
    ${payload}=    Create Dictionary    name=${NEW_NAME}    email=${NEW_EMAIL}    gender=female    status=inactive
    ${resp}=    PUT On Session    gorest    /users/${CREATED_USER_ID}    headers=${HEADERS}    json=${payload}
    Status Should Be    200    ${resp}
    ${updated_user}=    Set Variable    ${resp.json()}
    Should Be Equal As Integers    ${updated_user['id']}    ${CREATED_USER_ID}
    Should Be Equal    ${updated_user['gender']}    female
    Should Be Equal    ${updated_user['status']}    inactive

PATCH users
    ${payload}=    Create Dictionary    gender=male    status=active
    ${resp}=    PATCH On Session    gorest    /users/${CREATED_USER_ID}    headers=${HEADERS}    json=${payload}
    Status Should Be    200    ${resp}
    ${updated_user}=    Set Variable    ${resp.json()}
    Should Be Equal As Integers    ${updated_user['id']}    ${CREATED_USER_ID}
    Should Be Equal    ${updated_user['gender']}    male
    Should Be Equal    ${updated_user['status']}    active

DELETE users
    ${resp}=    DELETE On Session    gorest    /users/${CREATED_USER_ID}    headers=${HEADERS}
    Status Should Be    204    ${resp}
    Should Be Empty    ${resp.content}
