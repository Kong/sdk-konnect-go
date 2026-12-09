# ReplaceGroupBodyKind

Kind of the group. Immutable after creation: omit it to keep the current kind, or send the current kind;
any other value is rejected with a 400. `team` is not accepted: teams come from the organization import.
`kind` and the deprecated `type` may both be supplied only if they are identical; otherwise the request is rejected with a 400.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.ReplaceGroupBodyKindGroup

// Open enum: custom values can be created with a direct type cast
custom := components.ReplaceGroupBodyKind("custom_value")
```


## Values

| Name                          | Value                         |
| ----------------------------- | ----------------------------- |
| `ReplaceGroupBodyKindGroup`   | group                         |
| `ReplaceGroupBodyKindTeam`    | team                          |
| `ReplaceGroupBodyKindProject` | project                       |