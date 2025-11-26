*** Settings ***
Resource         resources/common.resource
Library          Collections

Suite Setup      Create API Session

*** Test Cases ***
List Posts Returns 100 Items And Valid Schema
    [Tags]    listposts
    ${resp}=    Get On Session    jsonph    /posts    timeout=15
    Should Be Equal As Integers    ${resp.status_code}    200
    ${data}=    Evaluate    json.loads($resp.text)    json
    Length Should Be    ${data}    100
    ${first}=    Get From List    ${data}    0
    ${last}=     Get From List    ${data}    -1
    Assert Post Schema    ${first}
    Assert Post Schema    ${last}

Fetch Specific Post By Id
    ${resp}=    Get On Session    jsonph    /posts/1    timeout=15
    Should Be Equal As Integers    ${resp.status_code}    200
    ${post}=    Evaluate    json.loads($resp.text)    json
    Assert Post Schema    ${post}
    Should Be Equal As Integers    ${post['id']}    1

Create Post Echoes Payload And Adds Id
    &{payload}=    Create Dictionary    title=hello    body=world    userId=1
    ${resp}=    Post On Session    jsonph    /posts    json=${payload}    timeout=15
    ${ok}=    Evaluate    $resp.status_code in (200, 201)
    Should Be True    ${ok}
    ${created}=    Evaluate    json.loads($resp.text)    json
    Dictionary Should Contain Key    ${created}    id
    Should Be Equal    ${created['title']}    ${payload['title']}
    Should Be Equal    ${created['body']}     ${payload['body']}
    Should Be Equal As Integers    ${created['userId']}  ${payload['userId']}

Posts Items Have Unique IDs
    ${resp}=    Get On Session    jsonph    /posts    timeout=15
    Should Be Equal As Integers    ${resp.status_code}    200
    ${data}=    Evaluate    json.loads($resp.text)    json
    @{ids}=    Create List
    FOR    ${it}    IN    @{data}
        ${id}=    Get From Dictionary    ${it}    id
        Append To List    ${ids}    ${id}
    END
    ${unique_len}=    Evaluate    len(set($ids))
    Length Should Be    ${ids}    ${unique_len}

Invalid Endpoint Returns 404
    ${resp}=    Get On Session    jsonph    /postz    expected_status=404    timeout=15
    Should Be Equal As Integers    ${resp.status_code}    404