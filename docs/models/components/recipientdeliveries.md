# RecipientDeliveries


## Supported Types

### AICostNotificationRecipientDeliveryPending

```go
recipientDeliveries := components.CreateRecipientDeliveriesPending(components.AICostNotificationRecipientDeliveryPending{/* values here */})
```

### AICostNotificationRecipientDeliveryDelivered

```go
recipientDeliveries := components.CreateRecipientDeliveriesDelivered(components.AICostNotificationRecipientDeliveryDelivered{/* values here */})
```

### AICostNotificationRecipientDeliveryFailed

```go
recipientDeliveries := components.CreateRecipientDeliveriesFailed(components.AICostNotificationRecipientDeliveryFailed{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch recipientDeliveries.Type {
	case components.RecipientDeliveriesTypePending:
		// recipientDeliveries.AICostNotificationRecipientDeliveryPending is populated
	case components.RecipientDeliveriesTypeDelivered:
		// recipientDeliveries.AICostNotificationRecipientDeliveryDelivered is populated
	case components.RecipientDeliveriesTypeFailed:
		// recipientDeliveries.AICostNotificationRecipientDeliveryFailed is populated
}
```
