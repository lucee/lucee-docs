### Mapping and relative paths

By default (`allowRealPath=true`) Lucee also resolves the path as a mapping or relative path, the same way the other file functions (`fileRead`, `fileWrite`, `cffile`, `directoryList`) do. So with a mapping `/myMapping`, `fileExists( "/myMapping/foo.txt" )` returns true when that mapped file exists, and tells you whether `fileRead( "/myMapping/foo.txt" )` will find the file.

Adobe ColdFusion does not resolve mappings in these functions and returns false for such a path. To get the same result on both engines, pass an absolute path, or set `allowRealPath=false`:

```luceescript
fileExists( expandPath( "/myMapping/foo.txt" ) );
fileExists( "/myMapping/foo.txt", false ); // absolute paths only
```
