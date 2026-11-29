# configure-module input Schema

```txt
http://schema.nethserver.org/homelable/configure-module-input.json
```

Configure homelable

| Abstract            | Extensible | Status         | Identifiable | Custom Properties | Additional Properties | Access Restrictions | Defined In                                                                                  |
| :------------------ | :--------- | :------------- | :----------- | :---------------- | :-------------------- | :------------------ | :------------------------------------------------------------------------------------------ |
| Can be instantiated | No         | Unknown status | No           | Forbidden         | Allowed               | none                | [configure-module-input.json](homelable/configure-module-input.json "open original schema") |

## configure-module input Type

`object` ([configure-module input](configure-module-input.md))

## configure-module input Examples

```json
{
  "host": "homelable.example.org",
  "http2https": true,
  "lets_encrypt": false,
  "admin_username": "admin",
  "admin_password": "Nethesis,1234",
  "scanner_ranges": [
    "192.168.1.0/24"
  ],
  "pasta_network": "10.255.255.0/24",
  "mcp_enabled": true,
  "mcp_host": "mcp.homelable.example.org",
  "mcp_http2https": true,
  "mcp_lets_encrypt": false,
  "mcp_ip_allowlist": [
    "192.168.1.0/24"
  ]
}
```

# configure-module input Properties

| Property                              | Type      | Required | Nullable       | Defined by                                                                                                                                                                        |
| :------------------------------------ | :-------- | :------- | :------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [host](#host)                         | `string`  | Required | cannot be null | [configure-module input](configure-module-input-properties-host.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/host")                         |
| [http2https](#http2https)             | `boolean` | Required | cannot be null | [configure-module input](configure-module-input-properties-http2https.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/http2https")             |
| [lets_encrypt](#lets_encrypt)         | `boolean` | Optional | cannot be null | [configure-module input](configure-module-input-properties-lets_encrypt.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/lets_encrypt")         |
| [admin_username](#admin_username)     | `string`  | Required | cannot be null | [configure-module input](configure-module-input-properties-admin_username.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_username")     |
| [admin_password](#admin_password)     | `string`  | Optional | cannot be null | [configure-module input](configure-module-input-properties-admin_password.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_password")     |
| [scanner_ranges](#scanner_ranges)     | `array`   | Required | cannot be null | [configure-module input](configure-module-input-properties-scanner_ranges.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/scanner_ranges")     |
| [pasta_network](#pasta_network)       | `string`  | Required | cannot be null | [configure-module input](configure-module-input-properties-pasta_network.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/pasta_network")       |
| [mcp_enabled](#mcp_enabled)           | `boolean` | Optional | cannot be null | [configure-module input](configure-module-input-properties-mcp_enabled.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_enabled")           |
| [mcp_host](#mcp_host)                 | Merged    | Optional | cannot be null | [configure-module input](configure-module-input-properties-mcp_host.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_host")                 |
| [mcp_http2https](#mcp_http2https)     | `boolean` | Optional | cannot be null | [configure-module input](configure-module-input-properties-mcp_http2https.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_http2https")     |
| [mcp_lets_encrypt](#mcp_lets_encrypt) | `boolean` | Optional | cannot be null | [configure-module input](configure-module-input-properties-mcp_lets_encrypt.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_lets_encrypt") |
| [mcp_ip_allowlist](#mcp_ip_allowlist) | `array`   | Optional | cannot be null | [configure-module input](configure-module-input-properties-mcp_ip_allowlist.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_ip_allowlist") |

## host

Host name of the Homelable web interface

`host`

* is required

* Type: `string`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-host.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/host")

### host Type

`string`

### host Constraints

**hostname**: the string must be a hostname, according to [RFC 1123, section 2.1](https://tools.ietf.org/html/rfc1123 "check the specification")

## http2https

Redirect HTTP requests to HTTPS

`http2https`

* is required

* Type: `boolean`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-http2https.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/http2https")

### http2https Type

`boolean`

## lets_encrypt

Request a Let's Encrypt certificate for the host name

`lets_encrypt`

* is optional

* Type: `boolean`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-lets_encrypt.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/lets_encrypt")

### lets_encrypt Type

`boolean`

## admin_username

Login name of the Homelable administrator

`admin_username`

* is required

* Type: `string`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-admin_username.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_username")

### admin_username Type

`string`

### admin_username Constraints

**pattern**: the string must match the following regular expression:&#x20;

```regexp
^[A-Za-z0-9._@-]{1,64}$
```

[try pattern](https://regexr.com/?expression=%5E%5BA-Za-z0-9._%40-%5D%7B1%2C64%7D%24 "try regular expression with regexr.com")

## admin_password

New password of the administrator, stored as a bcrypt hash. Required only the first time

`admin_password`

* is optional

* Type: `string`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-admin_password.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_password")

### admin_password Type

`string`

### admin_password Constraints

**maximum length**: the maximum number of characters for this string is: `72`

**minimum length**: the minimum number of characters for this string is: `8`

## scanner_ranges

Initial IPv4 networks to scan, in CIDR notation. The ranges saved from the Homelable UI take precedence

`scanner_ranges`

* is required

* Type: `string[]`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-scanner_ranges.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/scanner_ranges")

### scanner_ranges Type

`string[]`

### scanner_ranges Constraints

**minimum number of items**: the minimum number of items for this array is: `1`

## pasta_network

Private IPv4 subnet of the pod network. It must not overlap the scanned networks or any network the node can reach

`pasta_network`

* is required

* Type: `string`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-pasta_network.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/pasta_network")

### pasta_network Type

`string`

### pasta_network Constraints

**minimum length**: the minimum number of characters for this string is: `1`

## mcp_enabled

Enable the MCP server. Disabling it removes its route and its keys

`mcp_enabled`

* is optional

* Type: `boolean`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-mcp_enabled.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_enabled")

### mcp_enabled Type

`boolean`

## mcp_host

Host name of the MCP server, different from the web interface one. Required if the MCP server is enabled

`mcp_host`

* is optional

* Type: `string` ([Details](configure-module-input-properties-mcp_host.md))

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-mcp_host.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_host")

### mcp_host Type

`string` ([Details](configure-module-input-properties-mcp_host.md))

any of

* [Untitled undefined type in configure-module input](configure-module-input-properties-mcp_host-anyof-0.md "check type definition")

* [Untitled undefined type in configure-module input](configure-module-input-properties-mcp_host-anyof-1.md "check type definition")

## mcp_http2https

Redirect HTTP requests to the MCP server to HTTPS

`mcp_http2https`

* is optional

* Type: `boolean`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-mcp_http2https.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_http2https")

### mcp_http2https Type

`boolean`

## mcp_lets_encrypt

Request a Let's Encrypt certificate for the MCP host name

`mcp_lets_encrypt`

* is optional

* Type: `boolean`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-mcp_lets_encrypt.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_lets_encrypt")

### mcp_lets_encrypt Type

`boolean`

## mcp_ip_allowlist

Client networks allowed to reach the MCP server, in CIDR notation. Required if the MCP server is enabled

`mcp_ip_allowlist`

* is optional

* Type: `string[]`

* cannot be null

* defined in: [configure-module input](configure-module-input-properties-mcp_ip_allowlist.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/mcp_ip_allowlist")

### mcp_ip_allowlist Type

`string[]`
