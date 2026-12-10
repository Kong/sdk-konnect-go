# KongPrincipalAuthorizedResourceWarning

A caveat on the decision:
- `resource_acls_configured`: access control lists are configured on the model














  or MCP server itself (for a tool, on the tool or its server). They are not
  evaluated here and may still deny a request the access policies allow.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongPrincipalAuthorizedResourceWarningResourceAclsConfigured
```


## Values

| Name                                                           | Value                                                          |
| -------------------------------------------------------------- | -------------------------------------------------------------- |
| `KongPrincipalAuthorizedResourceWarningResourceAclsConfigured` | resource_acls_configured                                       |