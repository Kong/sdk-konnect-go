# ~~KongPrincipalType~~

Deprecated: use `kind`. Classifies the kind of principal. `agent` is a deployed AI agent,
`user` is a human in the organization, and null means not classified (`kind` `principal`).
Immutable after creation: on update or replace, omit it or send the current value.
In a request, `type` and `kind` may both be supplied only if they are identical; otherwise the request is rejected with a 400.


> :warning: **DEPRECATED**: This will be removed in a future release, please migrate away from it as soon as possible.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongPrincipalTypeAgent

// Open enum: custom values can be created with a direct type cast
custom := components.KongPrincipalType("custom_value")
```


## Values

| Name                     | Value                    |
| ------------------------ | ------------------------ |
| `KongPrincipalTypeAgent` | agent                    |
| `KongPrincipalTypeUser`  | user                     |