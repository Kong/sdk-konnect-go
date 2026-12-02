# Error

Why the delivery failed.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.ErrorNotAUser

// Open enum: custom values can be created with a direct type cast
custom := components.Error("custom_value")
```


## Values

| Name                         | Value                        |
| ---------------------------- | ---------------------------- |
| `ErrorNotAUser`              | not_a_user                   |
| `ErrorNoEmailAddress`        | no_email_address             |
| `ErrorNoTeamManager`         | no_team_manager              |
| `ErrorRecipientLookupFailed` | recipient_lookup_failed      |
| `ErrorMailboxPublishFailed`  | mailbox_publish_failed       |
| `ErrorEmailRenderFailed`     | email_render_failed          |
| `ErrorTransportError`        | transport_error              |
| `ErrorAttemptsExhausted`     | attempts_exhausted           |