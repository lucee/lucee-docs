<!--
{
  "title": "Language Server Protocol (LSP) for Lucee",
  "id": "language-server-protocol",
  "since": "6.1",
  "description": "This document explains how to configure the experimental Language Server Protocol support in Lucee CFML/CFScript and its current status.",
  "keywords": [
    "LSP",
    "language server",
    "IDE integration",
    "VS Code",
    "development tools",
    "code completion"
  ],
  "categories": ["server"],
  "related": [
    "lucee-editors-IDEs",
    "lucee-step-debugger"
  ]
}
-->

# Language Server Protocol (LSP) for Lucee

> **Status: experimental, not released.** Lucee core (`7.1` and `8.0`) contains the LSP server classes `LSPEndpointFactory.java` and `LSPUtil.java` (`core/src/main/java/lucee/runtime/lsp/`), and there is an experimental [lucee/extension-lsp](https://github.com/lucee/extension-lsp) repository (`0.0.0.2-SNAPSHOT`).
> However, the default handler component `LSPEndpoint.cfc` is **not included** in Lucee core or in `extension-lsp`. `extension-lsp` has no releases or tags, is not published to Maven or the Lucee download server, and its latest CI build on `master` failed.
> There is currently no released, working Lucee LSP endpoint to point an editor or tool at. The configuration below documents the built-in LSP server and is kept for reference.
> For existing editor and IDE options, see [[lucee-editors-IDEs]].

The Lucee Language Server Protocol support is intended to provide modern IDE features for Lucee CFML/CFScript development, such as code completion, go to definition, and syntax validation in compatible editors like VS Code.

## Configuration

The LSP server can be configured using either environment variables or system properties. Both methods support the same configuration options.

### Environment Variables

```bash
# Enable/disable the LSP server (default: false)
export LUCEE_LSP_ENABLED=true

# Set the port number (default: 2089)
export LUCEE_LSP_PORT=2089

# Configure the CFML component that handles LSP requests (default component is not included, see below)
export LUCEE_LSP_COMPONENT="org.lucee.cfml.lsp.LSPEndpoint"

# Control component instance reuse (default: false)
export LUCEE_LSP_STATELESS=false
```

### System Properties

The same settings can be configured using Java system properties:

```bash
-Dlucee.lsp.enabled=true
-Dlucee.lsp.port=2089
-Dlucee.lsp.component=org.lucee.cfml.lsp.LSPEndpoint
-Dlucee.lsp.stateless=false
```

## Configuration Options

| Option | Description | Default Value |
|--------|-------------|---------------|
| lucee.lsp.enabled | Enables/disables the LSP server | false |
| lucee.lsp.port | Port number for the LSP server | 2089 |
| lucee.lsp.component | CFML component that handles LSP requests (default component is not included, see below) | org.lucee.cfml.lsp.LSPEndpoint |
| lucee.lsp.stateless | When false, reuses the same component instance for all requests. When true, creates a new instance for each request. | false |

## Component Implementation

The LSP server delegates all language-specific functionality to a CFML component. By default, it looks for the component `org.lucee.cfml.lsp.LSPEndpoint`, which earlier versions of this page described at:

```
{lucee-root-directory}/lucee-server/context/components/org/lucee/cfml/lsp/LSPEndpoint.cfc
```

This file is **not included** in current Lucee releases or in [lucee/extension-lsp](https://github.com/lucee/extension-lsp), so you will not find it there. Note that the extension's own default component name is `org.lucee.extension.lsp.LSPEndpoint`, which is also not included.

A handler component must implement the `execute` method that receives JSON-formatted LSP messages. The following is only an outline of that interface, not a working LSP implementation:

```cfml
// outline of an LSP handler component
component {
    public string function execute(required string jsonMessage) {
        var json=deserializeJSON(jsonMessage);
        systemOutput(json,1,1);
        json.addition="myAddition";
        return serializeJSON(json);
    }
}
```

You can point the LSP server at your own component using the `lucee.lsp.component` configuration option.

## Logging

The LSP server logs its activity to Lucee's logging system. By default, it uses the 'application' log, but you can configure a specific 'lsp' log in your Lucee configuration.

## Startup and Shutdown

The LSP server automatically starts when Lucee initializes if `lucee.lsp.enabled` is set to true. It runs in a daemon thread and will automatically shut down when Lucee stops.
