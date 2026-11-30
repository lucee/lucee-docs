### encodeFor

With the attribute `encodeFor` every expression in the body of the tag is encoded for the given target, the same as wrapping it in the matching `encodeFor` function.

`encodeFor` must be set on the tag. `this.tag.output.encodefor` in `Application.cfc` does not apply it, because the encoding is compiled into each expression from the tag attribute. See [LDEV-4008](https://luceeserver.atlassian.net/browse/LDEV-4008).

To exclude an expression from the encoding, for example a value that is already encoded or intentionally contains markup, wrap it with [[function-preserveencoding]]:

```lucee+trycf
<cfset name = "<b>Susi</b>">
<cfset signature = "<i>The Lucee Team</i>">
<cfoutput encodeFor="html">
	#name#<br>
	#preserveEncoding( signature )#
</cfoutput>
```
