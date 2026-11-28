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
  "pasta_network": "10.255.255.0/24"
}
```

# configure-module input Properties

| Property                          | Type      | Required | Nullable       | Defined by                                                                                                                                                                    |
| :-------------------------------- | :-------- | :------- | :------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [host](#host)                     | `string`  | Required | cannot be null | [configure-module input](configure-module-input-properties-host.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/host")                     |
| [http2https](#http2https)         | `boolean` | Required | cannot be null | [configure-module input](configure-module-input-properties-http2https.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/http2https")         |
| [lets_encrypt](#lets_encrypt)     | `boolean` | Optional | cannot be null | [configure-module input](configure-module-input-properties-lets_encrypt.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/lets_encrypt")     |
| [admin_username](#admin_username) | `string`  | Required | cannot be null | [configure-module input](configure-module-input-properties-admin_username.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_username") |
| [admin_password](#admin_password) | `string`  | Optional | cannot be null | [configure-module input](configure-module-input-properties-admin_password.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_password") |
| [scanner_ranges](#scanner_ranges) | `array`   | Required | cannot be null | [configure-module input](configure-module-input-properties-scanner_ranges.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/scanner_ranges") |
| [pasta_network](#pasta_network)   | `string`  | Required | cannot be null | [configure-module input](configure-module-input-properties-pasta_network.md "http://schema.nethserver.org/homelable/configure-module-input.json#/properties/pasta_network")   |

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
