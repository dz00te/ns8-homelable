# Untitled string in configure-module input Schema

```txt
http://schema.nethserver.org/homelable/configure-module-input.json#/properties/admin_username
```

Login name of the Homelable administrator

| Abstract            | Extensible | Status         | Identifiable            | Custom Properties | Additional Properties | Access Restrictions | Defined In                                                                                    |
| :------------------ | :--------- | :------------- | :---------------------- | :---------------- | :-------------------- | :------------------ | :-------------------------------------------------------------------------------------------- |
| Can be instantiated | No         | Unknown status | Unknown identifiability | Forbidden         | Allowed               | none                | [configure-module-input.json\*](homelable/configure-module-input.json "open original schema") |

## admin_username Type

`string`

## admin_username Constraints

**pattern**: the string must match the following regular expression:&#x20;

```regexp
^[A-Za-z0-9._@-]{1,64}$
```

[try pattern](https://regexr.com/?expression=%5E%5BA-Za-z0-9._%40-%5D%7B1%2C64%7D%24 "try regular expression with regexr.com")
