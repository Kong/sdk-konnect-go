# Field

The field the predicate compares.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.FieldSubject

// Open enum: custom values can be created with a direct type cast
custom := components.Field("custom_value")
```


## Values

| Name           | Value          |
| -------------- | -------------- |
| `FieldSubject` | subject        |
| `FieldGroup`   | group          |
| `FieldTeam`    | team           |