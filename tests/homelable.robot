*** Settings ***
Library    SSHLibrary

*** Variables ***
${ADMIN_USER}    admin
${ADMIN_PASSWORD}    Nethesis,1234
${module_id}    ${EMPTY}
${HOST}    homelable.ci.test
${CONFIG}    "host":"${HOST}","http2https":false,"lets_encrypt":false,"admin_username":"admin","scanner_ranges":["192.168.122.0/24"],"pasta_network":"10.255.255.0/24"

*** Keywords ***
Login to cluster-admin
    New Page    https://${NODE_ADDR}/cluster-admin/
    Fill Text    text="Username"    ${ADMIN_USER}
    Click    button >> text="Continue"
    Fill Text    text="Password"    ${ADMIN_PASSWORD}
    Click    button >> text="Log in"
    Wait For Elements State    css=#main-content    visible    timeout=10s

Check homelable page
    ${output}  ${rc} =    Execute Command    curl -f -s -H "Host: ${HOST}" http://127.0.0.1/
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Contain    ${output}    <title>Homelable</title>

Check homelable backend
    ${output}  ${rc} =    Execute Command    curl -f -s -H "Host: ${HOST}" http://127.0.0.1/api/v1/health
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Contain    ${output}    "status":"ok"

*** Test Cases ***
Check if homelable is installed correctly
    ${output}  ${rc} =    Execute Command    add-module ${IMAGE_URL} 1
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    &{output} =    Evaluate    ${output}
    Set Global Variable    ${module_id}    ${output.module_id}

Take screenshots
    [Tags]    ui
    Import Library    Browser
    New Browser    chromium    headless=True
    New Context    ignoreHTTPSErrors=True
    Login to cluster-admin
    Go To    https://${NODE_ADDR}/cluster-admin/#/apps/${module_id}
    Wait For Elements State    iframe >>> h2 >> text="Status"    visible    timeout=10s
    Sleep    5s
    Take Screenshot    filename=${OUTPUT DIR}/browser/screenshot/1._Status.png
    Go To    https://${NODE_ADDR}/cluster-admin/#/apps/${module_id}?page=settings
    Wait For Elements State    iframe >>> h2 >> text="Settings"    visible    timeout=10s
    Sleep    5s
    Take Screenshot    filename=${OUTPUT DIR}/browser/screenshot/2._Settings.png
    Close Browser

Check that the first configuration requires the admin password
    # configure-module/10validate exits 2 on validation errors
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG}}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  2

Check that an overlapping pod network is refused
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{"host":"${HOST}","http2https":false,"admin_username":"admin","admin_password":"Nethesis,1234","scanner_ranges":["10.255.0.0/16"],"pasta_network":"10.255.255.0/24"}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  2

Check if homelable can be configured
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG},"admin_password":"Nethesis,1234"}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0

Check if homelable works as expected
    Wait Until Keyword Succeeds    120s    5s    Check homelable page
    Wait Until Keyword Succeeds    120s    5s    Check homelable backend

Check that saving without password keeps the configuration valid
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG}}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
    Wait Until Keyword Succeeds    120s    5s    Check homelable backend

Check if homelable is removed correctly
    ${rc} =    Execute Command    remove-module --no-preserve ${module_id}
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
