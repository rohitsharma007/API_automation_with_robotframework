*** Settings ***
Library           RequestsLibrary
Library           Collections

*** Variables ***
${BASE_URL}       https://jsonplaceholder.typicode.com

*** Keywords ***
Create API Session
    &{headers}=    Create Dictionary    Accept=application/json
    Create Session    jsonph    ${BASE_URL}    headers=${headers}

Assert Post Schema
    [Arguments]    ${item}
    Dictionary Should Contain Key    ${item}    userId
    Dictionary Should Contain Key    ${item}    id
    Dictionary Should Contain Key    ${item}    title
    Dictionary Should Contain Key    ${item}    body
    ${is_uid_int}=    Evaluate    isinstance($item['userId'], int)
    Should Be True    ${is_uid_int}
    ${is_id_int}=     Evaluate    isinstance($item['id'], int)
    Should Be True    ${is_id_int}
    Should Not Be Empty    ${item['title']}
    Should Not Be Empty    ${item['body']}