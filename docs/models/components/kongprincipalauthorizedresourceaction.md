# KongPrincipalAuthorizedResourceAction

The action guarding the resource: `CallModel` for models, `Connect` for MCP
servers (the session and every request but tool calls), and `CallTool` for MCP
tools.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongPrincipalAuthorizedResourceActionCallModel

// Open enum: custom values can be created with a direct type cast
custom := components.KongPrincipalAuthorizedResourceAction("custom_value")
```


## Values

| Name                                             | Value                                            |
| ------------------------------------------------ | ------------------------------------------------ |
| `KongPrincipalAuthorizedResourceActionCallModel` | CallModel                                        |
| `KongPrincipalAuthorizedResourceActionConnect`   | Connect                                          |
| `KongPrincipalAuthorizedResourceActionCallTool`  | CallTool                                         |