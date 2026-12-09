# CreateGroupBodyKind

Kind of the group. When both `kind` and the deprecated `type` are omitted, the group is a `group`.
Immutable after creation. `team` is not accepted: teams come from the organization import.
`kind` and the deprecated `type` may both be supplied only if they are identical; otherwise the request is rejected with a 400.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.CreateGroupBodyKindGroup

// Open enum: custom values can be created with a direct type cast
custom := components.CreateGroupBodyKind("custom_value")
```


## Values

| Name                         | Value                        |
| ---------------------------- | ---------------------------- |
| `CreateGroupBodyKindGroup`   | group                        |
| `CreateGroupBodyKindTeam`    | team                         |
| `CreateGroupBodyKindProject` | project                      |