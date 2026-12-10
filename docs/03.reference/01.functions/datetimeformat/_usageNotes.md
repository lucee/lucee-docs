### Locale-style masks (`short`, `medium`, `long`, `full`)

These masks use the localized date/time patterns of the JVM (CLDR locale data since Java 9). The result therefore depends on the Java version and the locale.

Since Java 9 the `en_US` patterns put a comma between the date and the time, for example `dateTimeFormat( "2021-01-01 19:00", "short" )` returns `1/1/21, 7:00 PM` and `medium` returns `Jan 1, 2021, 7:00:00 PM`. Adobe ColdFusion on the same Java version returns the same.

If you need a fixed format, use an explicit mask, for example `dateTimeFormat( date, "m/d/yy h:nn tt" )`.
