### Comparing a Java `char`

In comparisons a Java `char` is treated as a one-character string. With `c = javacast( "char", "1" )`, `c == "1"` and `c == 1` are true, while `c > 10` and `c == 49` are false.

Arithmetic uses the character's code point instead, so `c + 10` returns `59`. Adobe ColdFusion compares a `char` with a number by its code point as well.

See also [[operators]].
