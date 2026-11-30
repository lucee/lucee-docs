<cfscript>
function getAvailableExtensions() {
	// LDEV-7036: list locally installed extensions, do not call the legacy extension provider
	var qry = extensionlist();
	querySort(qry, "name");
	if (!listFindNoCase(qry.columnList, "older")) {
		queryAddColumn(qry, "older", "array");
		loop query=qry {
			querySetCell(qry, "older", [], qry.currentrow);
		}
	}
	return qry;
}
	
extensions=getAvailableExtensions();
</cfscript>



