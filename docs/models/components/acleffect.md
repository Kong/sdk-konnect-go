# ACLEffect

Whether the ACL allows or denies access to the matched resources. An `allow` ACL generates a CEDAR `permit` policy, a `deny` ACL generates a `forbid` policy. The ACL's effect is distinct from the CEDAR `action` it guards (`CallModel` for models; `CallTool` for tools and `Connect` for an MCP server's session), which the ACL does not choose. For a request the gateway enforces ACLs on — model calls, and MCP requests when MCP enforcement is enabled — a request no `allow` ACL matches is denied, and when an `allow` and a `deny` ACL both match, the deny applies.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.ACLEffectAllow

// Open enum: custom values can be created with a direct type cast
custom := components.ACLEffect("custom_value")
```


## Values

| Name             | Value            |
| ---------------- | ---------------- |
| `ACLEffectAllow` | allow            |
| `ACLEffectDeny`  | deny             |