# AICostNotificationDeliveryStatus

The progress of one message to one channel:

- `pending`: the message is queued, being sent, or waiting for a retry.
- `delivered`: the message was accepted for delivery:
  - For a Slack channel, Slack's webhook answered with a `2xx` status.
  - For an email channel, the email was queued for every recipient at Konnect's email service.
  - For a Konnect webhook channel, Konnect Notification Hub accepted the event for delivery.
- `failed`: the message couldn't be delivered, and `error` says why.

A later rejection, suppression, or bounce by the email service doesn't change a `delivered` status, and neither does Konnect Notification Hub dropping the event later.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostNotificationDeliveryStatusPending

// Open enum: custom values can be created with a direct type cast
custom := components.AICostNotificationDeliveryStatus("custom_value")
```


## Values

| Name                                        | Value                                       |
| ------------------------------------------- | ------------------------------------------- |
| `AICostNotificationDeliveryStatusPending`   | pending                                     |
| `AICostNotificationDeliveryStatusDelivered` | delivered                                   |
| `AICostNotificationDeliveryStatusFailed`    | failed                                      |