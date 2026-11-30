encode for what, valid values are:

- **css:** for output inside Cascading Style Sheets (CSS)
- **dn:** for output in LDAP Distinguished Names
- **html:** for output inside HTML
- **html_attr:** for output inside HTML Attributes
- **javascript:** for output inside JavaScript
- **ldap:** for output in LDAP queries
- **url:** for output in URL
- **vbscript:** for output inside vbscript
- **xml:** for output inside XML
- **xml_attr:** for output inside XML Attributes
- **xpath:** for output in XPath

`encodeFor` must be set on the `cfoutput` tag itself. Setting `this.tag.output.encodefor` in `Application.cfc`, or the equivalent tag default via `cfapplication` / `application action="update"`, does not apply encoding. The encoding is applied at compile time from the attribute on the tag. See [LDEV-4008](https://luceeserver.atlassian.net/browse/LDEV-4008).
