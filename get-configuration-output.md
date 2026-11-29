# get-configuration output Schema

```txt
http://schema.nethserver.org/homelable/get-configuration-output.json
```

Get homelable configuration

| Abstract            | Extensible | Status         | Identifiable | Custom Properties | Additional Properties | Access Restrictions | Defined In                                                                                      |
| :------------------ | :--------- | :------------- | :----------- | :---------------- | :-------------------- | :------------------ | :---------------------------------------------------------------------------------------------- |
| Can be instantiated | No         | Unknown status | No           | Forbidden         | Allowed               | none                | [get-configuration-output.json](homelable/get-configuration-output.json "open original schema") |

## get-configuration output Type

`object` ([get-configuration output](get-configuration-output.md))

## get-configuration output Examples

```json
{
  "host": "homelable.example.org",
  "http2https": true,
  "lets_encrypt": false,
  "admin_username": "admin",
  "scanner_ranges": [
    "192.168.1.0/24"
  ],
  "pasta_network": "10.255.255.0/24",
  "admin_password_set": true,
  "mcp_enabled": true,
  "mcp_host": "mcp.homelable.example.org",
  "mcp_http2https": true,
  "mcp_lets_encrypt": false,
  "mcp_ip_allowlist": [
    "192.168.1.0/24"
  ],
  "mcp_api_key_set": true
}
```

# get-configuration output Properties

| Property                                  | Type      | Required | Nullable       | Defined by                                                                                                                                                                                  |
| :---------------------------------------- | :-------- | :------- | :------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [host](#host)                             | `string`  | Required | cannot be null | [get-configuration output](get-configuration-output-properties-host.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/host")                             |
| [http2https](#http2https)                 | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-http2https.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/http2https")                 |
| [lets_encrypt](#lets_encrypt)             | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-lets_encrypt.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/lets_encrypt")             |
| [admin_username](#admin_username)         | `string`  | Required | cannot be null | [get-configuration output](get-configuration-output-properties-admin_username.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/admin_username")         |
| [scanner_ranges](#scanner_ranges)         | `array`   | Required | cannot be null | [get-configuration output](get-configuration-output-properties-scanner_ranges.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/scanner_ranges")         |
| [pasta_network](#pasta_network)           | `string`  | Required | cannot be null | [get-configuration output](get-configuration-output-properties-pasta_network.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/pasta_network")           |
| [admin_password_set](#admin_password_set) | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-admin_password_set.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/admin_password_set") |
| [mcp_enabled](#mcp_enabled)               | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-mcp_enabled.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_enabled")               |
| [mcp_host](#mcp_host)                     | `string`  | Required | cannot be null | [get-configuration output](get-configuration-output-properties-mcp_host.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_host")                     |
| [mcp_http2https](#mcp_http2https)         | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-mcp_http2https.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_http2https")         |
| [mcp_lets_encrypt](#mcp_lets_encrypt)     | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-mcp_lets_encrypt.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_lets_encrypt")     |
| [mcp_ip_allowlist](#mcp_ip_allowlist)     | `array`   | Required | cannot be null | [get-configuration output](get-configuration-output-properties-mcp_ip_allowlist.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_ip_allowlist")     |
| [mcp_api_key_set](#mcp_api_key_set)       | `boolean` | Required | cannot be null | [get-configuration output](get-configuration-output-properties-mcp_api_key_set.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_api_key_set")       |

## host

Host name of the Homelable web interface, empty if not configured

`host`

* is required

* Type: `string`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-host.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/host")

### host Type

`string`

## http2https



`http2https`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-http2https.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/http2https")

### http2https Type

`boolean`

## lets_encrypt



`lets_encrypt`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-lets_encrypt.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/lets_encrypt")

### lets_encrypt Type

`boolean`

## admin_username



`admin_username`

* is required

* Type: `string`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-admin_username.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/admin_username")

### admin_username Type

`string`

## scanner_ranges



`scanner_ranges`

* is required

* Type: `string[]`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-scanner_ranges.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/scanner_ranges")

### scanner_ranges Type

`string[]`

## pasta_network



`pasta_network`

* is required

* Type: `string`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-pasta_network.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/pasta_network")

### pasta_network Type

`string`

## admin_password_set

True if the administrator password hash is set

`admin_password_set`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-admin_password_set.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/admin_password_set")

### admin_password_set Type

`boolean`

## mcp_enabled



`mcp_enabled`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-mcp_enabled.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_enabled")

### mcp_enabled Type

`boolean`

## mcp_host

Host name of the MCP server, empty if not configured

`mcp_host`

* is required

* Type: `string`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-mcp_host.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_host")

### mcp_host Type

`string`

## mcp_http2https



`mcp_http2https`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-mcp_http2https.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_http2https")

### mcp_http2https Type

`boolean`

## mcp_lets_encrypt



`mcp_lets_encrypt`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-mcp_lets_encrypt.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_lets_encrypt")

### mcp_lets_encrypt Type

`boolean`

## mcp_ip_allowlist



`mcp_ip_allowlist`

* is required

* Type: `string[]`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-mcp_ip_allowlist.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_ip_allowlist")

### mcp_ip_allowlist Type

`string[]`

## mcp_api_key_set

True if the MCP client key exists. The key itself is never returned

`mcp_api_key_set`

* is required

* Type: `boolean`

* cannot be null

* defined in: [get-configuration output](get-configuration-output-properties-mcp_api_key_set.md "http://schema.nethserver.org/homelable/get-configuration-output.json#/properties/mcp_api_key_set")

### mcp_api_key_set Type

`boolean`
