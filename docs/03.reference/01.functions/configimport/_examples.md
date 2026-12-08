```luceescript

// Import Lucee Server configuration to CFConfig JSON format
data = {
    "extensions": [
        {
            "id": "EFDEB172-F52E-4D84-9CD1-A1F561B3DFC8",
            "name": "Lucene Search",
            "version": "2.4.2.4"
        }
    ]
};
writeDump(ConfigImport(data, "server", "lucee_password"));

```

```luceescript

// Import Lucee Server configuration from a .CFConfig JSON file
writeDump(ConfigImport("path/to/.CFConfig.json", "server", "lucee_password"));

```

```luceescript

// Import a datasource, the password is read from the environment variable MYDB_PASSWORD when Lucee loads the configuration
// and the placeholder is stored as it is (a ${MYDB_PASSWORD} placeholder would be resolved here and written as plain text)
data = {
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
};
writeDump(ConfigImport(data, "server", "lucee_password"));

```
