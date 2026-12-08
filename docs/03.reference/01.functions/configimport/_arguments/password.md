Password to access the configuration, depending on the value set for the attribute type. 

If not set Lucee will check in the following places for the password (replace {type} with the actual type chosen for the attribute type).

Environment variable "LUCEE_{type}_ADMIN_PASSWORD" or system property "lucee.{type}.admin.password".

This is not the login of the Lucee Administrator (`cfadmin action="connect"`), the password is always needed. If the server has no administrator password yet, the password of the first import is set as the administrator password.
