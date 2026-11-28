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
  "admin_password_set": true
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
