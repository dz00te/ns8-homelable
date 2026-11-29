*** Settings ***
Library    SSHLibrary

*** Variables ***
${ADMIN_USER}    admin
${ADMIN_PASSWORD}    Nethesis,1234
${module_id}    ${EMPTY}
${HOST}    homelable.ci.test
${MCP_HOST}    mcp.ci.test
${MCP_CONFIG}    "mcp_enabled":true,"mcp_host":"${MCP_HOST}","mcp_http2https":false,"mcp_lets_encrypt":false,"mcp_ip_allowlist":["127.0.0.1/32"]
${MCP_INIT}    {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"robot","version":"1.0"}}}
${CONFIG}    "host":"${HOST}","http2https":false,"lets_encrypt":false,"admin_username":"admin","scanner_ranges":["192.168.122.0/24"],"pasta_network":"10.255.255.0/24"
# Settings different from the create-module defaults, to check that the clone keeps them
${CLONE_CONFIG}    "host":"${HOST}","http2https":false,"lets_encrypt":false,"admin_username":"robot","scanner_ranges":["192.168.122.0/24"],"pasta_network":"10.254.254.0/24"
${clone_id}    ${EMPTY}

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

Check MCP endpoint without key
    # curl runs on the node: Traefik sees 127.0.0.1, the allowlist entry
    ${output}  ${rc} =    Execute Command    curl -s -o /dev/null -w '\%{http_code}' -X POST -H "Host: ${MCP_HOST}" -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" -d '${MCP_INIT}' http://127.0.0.1/mcp/
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Be Equal As Strings    ${output}    401

Check MCP key refused
    [Arguments]    ${key}
    ${output}  ${rc} =    Execute Command    curl -s -o /dev/null -w '\%{http_code}' -X POST -H "Host: ${MCP_HOST}" -H "X-API-Key: ${key}" -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" -d '${MCP_INIT}' http://127.0.0.1/mcp/
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Be Equal As Strings    ${output}    401

Read MCP service key hash
    # compare hashes only: the service key never appears in the test log
    ${hash}  ${rc} =    Execute Command    runagent -m ${module_id} bash -c "sed -n 's/^MCP_SERVICE_KEY=//p' secrets.env | sha256sum"
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    # e3b0c442... is the hash of an empty string: the key must exist
    Should Not Start With    ${hash}    e3b0c442
    RETURN    ${hash}

Check MCP initialize with key
    [Arguments]    ${key}
    ${output}  ${rc} =    Execute Command    curl -f -s -X POST -H "Host: ${MCP_HOST}" -H "X-API-Key: ${key}" -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" -d '${MCP_INIT}' http://127.0.0.1/mcp/
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Contain    ${output}    "serverInfo"

Check environment variable
    [Arguments]    ${mid}    ${line}
    ${rc} =    Execute Command    runagent -m ${mid} grep -qx '${line}' environment
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0    ${mid}: ${line} not found

Read secret hash
    # compare hashes only: the secret never appears in the test log
    [Arguments]    ${mid}    ${name}
    ${hash}  ${rc} =    Execute Command    runagent -m ${mid} bash -c "sed -n 's/^${name}=//p' secrets.env | sha256sum"
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    # e3b0c442... is the hash of an empty string: the secret must exist
    Should Not Start With    ${hash}    e3b0c442
    RETURN    ${hash}

Check MCP service active
    [Arguments]    ${mid}
    ${rc} =    Execute Command    runagent -m ${mid} systemctl --user is-active homelable-mcp.service
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0

Remove the clone
    IF    "${clone_id}"
        Execute Command    remove-module --no-preserve ${clone_id}
    END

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

Check that the MCP server requires its settings
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG},"mcp_enabled":true}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  2

Check that the MCP host must differ from the app host
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG},${MCP_CONFIG},"mcp_host":"${HOST}"}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  2

Check if the MCP server can be enabled
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG},${MCP_CONFIG}}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0

Check that the MCP server refuses requests without key
    Wait Until Keyword Succeeds    120s    5s    Check MCP endpoint without key

Check that the MCP server accepts the client key
    ${key}  ${rc} =    Execute Command    runagent -m ${module_id} sed -n 's/^MCP_API_KEY=//p' secrets.env
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Match Regexp    ${key}    ^[0-9a-f]{64}$
    Set Suite Variable    ${MCP_KEY}    ${key}
    Wait Until Keyword Succeeds    60s    5s    Check MCP initialize with key    ${MCP_KEY}

Check that saving again keeps the MCP client key
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG},${MCP_CONFIG}}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
    Wait Until Keyword Succeeds    120s    5s    Check MCP initialize with key    ${MCP_KEY}

Check that the MCP client key can be regenerated
    ${service_hash} =    Read MCP service key hash
    ${rc} =    Execute Command    api-cli run module/${module_id}/regenerate-mcp-key --data '{}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
    ${key}  ${rc} =    Execute Command    runagent -m ${module_id} sed -n 's/^MCP_API_KEY=//p' secrets.env
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    Should Match Regexp    ${key}    ^[0-9a-f]{64}$
    Should Not Be Equal As Strings    ${key}    ${MCP_KEY}
    Wait Until Keyword Succeeds    60s    5s    Check MCP key refused    ${MCP_KEY}
    Wait Until Keyword Succeeds    60s    5s    Check MCP initialize with key    ${key}
    ${new_service_hash} =    Read MCP service key hash
    Should Be Equal As Strings    ${new_service_hash}    ${service_hash}

Check that a clone keeps the source settings
    [Teardown]    Remove the clone
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CLONE_CONFIG},${MCP_CONFIG}}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
    ${output}  ${rc} =    Execute Command    api-cli run cluster/clone-module --data '{"module":"${module_id}","node":1,"replace":false}'
    ...    return_rc=True
    Should Be Equal As Integers    ${rc}  0
    ${result} =    Evaluate    json.loads($output)    modules=json
    Set Test Variable    ${clone_id}    ${result}[module_id]
    FOR    ${name}    ${value}    IN
    ...    MCP_ENABLED    True
    ...    TRAEFIK_HTTP2HTTPS    False
    ...    HOMELABLE_ADMIN_USER    robot
    ...    PASTA_NETWORK    10.254.254.0/24
    ...    MCP_HOST    ${MCP_HOST}
    ...    MCP_IP_ALLOWLIST    127.0.0.1/32
        Check environment variable    ${clone_id}    ${name}=${value}
    END
    # The clone gets its own MCP port, but the same keys (a move is a clone)
    ${src_port} =    Execute Command    runagent -m ${module_id} sed -n 's/^TCP_MCP_PORT=//p' environment
    ${dst_port} =    Execute Command    runagent -m ${clone_id} sed -n 's/^TCP_MCP_PORT=//p' environment
    Should Not Be Empty    ${dst_port}
    Should Not Be Equal As Strings    ${dst_port}    ${src_port}
    ${src_hash} =    Read secret hash    ${module_id}    MCP_API_KEY
    ${dst_hash} =    Read secret hash    ${clone_id}    MCP_API_KEY
    Should Be Equal As Strings    ${dst_hash}    ${src_hash}
    Wait Until Keyword Succeeds    120s    5s    Check MCP service active    ${clone_id}

Check if the MCP server can be disabled
    ${rc} =    Execute Command    api-cli run module/${module_id}/configure-module --data '{${CONFIG}}'
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
    ${output} =    Execute Command    curl -s -o /dev/null -w '\%{http_code}' -H "Host: ${MCP_HOST}" http://127.0.0.1/mcp/
    Should Be Equal As Strings    ${output}    404
    ${rc} =    Execute Command    runagent -m ${module_id} systemctl --user is-active homelable-mcp.service
    ...    return_rc=True  return_stdout=False
    Should Not Be Equal As Integers    ${rc}  0
    ${rc} =    Execute Command    runagent -m ${module_id} grep -q '^MCP_' secrets.env
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  1
    Wait Until Keyword Succeeds    120s    5s    Check homelable backend

Check if homelable is removed correctly
    ${rc} =    Execute Command    remove-module --no-preserve ${module_id}
    ...    return_rc=True  return_stdout=False
    Should Be Equal As Integers    ${rc}  0
