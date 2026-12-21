# NotificationEvent

The notification event of the firing: a reference by default, or the full threshold event when the request sends `expand=notification_event`.


## Supported Types

### AICostNotificationThresholdEvent

```go
notificationEvent := components.CreateNotificationEventAICostNotificationThresholdEvent(components.AICostNotificationThresholdEvent{/* values here */})
```

### AICostNotificationEventReference

```go
notificationEvent := components.CreateNotificationEventAICostNotificationEventReference(components.AICostNotificationEventReference{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch notificationEvent.Type {
	case components.NotificationEventTypeAICostNotificationThresholdEvent:
		// notificationEvent.AICostNotificationThresholdEvent is populated
	case components.NotificationEventTypeAICostNotificationEventReference:
		// notificationEvent.AICostNotificationEventReference is populated
}
```
