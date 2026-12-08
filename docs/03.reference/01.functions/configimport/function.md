---
title: ConfigImport
id: function-configimport
related:
- function-configtranslate
- config
- secret-management
categories:
- server
description: Imports configuration using the "CFConfig.json" format.
---

Imports server configuration defined based on the [CFConfig](https://cfconfig.ortusbooks.com/the-basics/config-items) schema.

This configuration can be provided as a path (String) to a JSON based file or as a `Struct`.

## Placeholders

The values inside the provided configuration can use placeholders. How a placeholder is handled depends on its form:

| Placeholder | Handling |
| --- | --- |
| `${key:default}` | Resolved by `ConfigImport()` at import time, and the **resolved value is written to the configuration as plain text**. |
| `{env:NAME}`, `{system:name}`, `{secret:provider:key}`, `{secret:key}` | Not touched by `ConfigImport()`. The placeholder is stored as written and Lucee resolves it when it loads the configuration. |
| [[configuration-directory-placeholders]] such as `{lucee-config}` | Not touched, evaluated dynamically when used. |

For `${key:default}` the function checks for the actual value in 3 places (in this order):

- Function arguments "params" (if provided)
- System properties
- Environment variables

Because of this, do not use `${key:default}` for passwords and other secrets, as the real value would end up in `.CFConfig.json`. Use `{env:NAME}`, `{system:name}` or `{secret:provider:key}` instead, for example for the password of a datasource:

```json
{
  "dataSources": {
    "mydb": {
      "class": "org.h2.Driver",
      "bundleName": "org.lucee.h2",
      "dsn": "jdbc:h2:file:/data/mydb",
      "database": "mydb",
      "username": "sa",
      "password": "{env:MYDB_PASSWORD}"
    }
  }
}
```

An `encrypted:` password (as written by the Lucee Administrator) is imported as it is, and a plain text password is stored as plain text, `ConfigImport()` does not encrypt anything. See [[config]] for more details about placeholders and passwords in the configuration, and [[secret-management]] for secret providers (Lucee 7).

## Authentication

`ConfigImport()` does not use a login of the Lucee Administrator, so a previous `<cfadmin action="connect">` has no effect on it. The server administrator password has to be provided in one of these ways:

- the argument "password"
- the environment variable `LUCEE_SERVER_ADMIN_PASSWORD`
- the system property `lucee.server.admin.password`

If none of them is set, the function throws an exception. If a password is provided, but it does not match the server administrator password, the import is rejected.

If the server has no administrator password yet, the password provided with the first import is set as the server administrator password.
