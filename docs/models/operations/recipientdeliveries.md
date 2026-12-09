# RecipientDeliveries


## Supported Types

### AICostNotificationRecipientDeliveryPending

```go
recipientDeliveries := operations.CreateRecipientDeliveriesPending(components.AICostNotificationRecipientDeliveryPending{/* values here */})
```

### AICostNotificationRecipientDeliveryDelivered

```go
recipientDeliveries := operations.CreateRecipientDeliveriesDelivered(components.AICostNotificationRecipientDeliveryDelivered{/* values here */})
```

### AICostNotificationRecipientDeliveryFailed

```go
recipientDeliveries := operations.CreateRecipientDeliveriesFailed(components.AICostNotificationRecipientDeliveryFailed{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch recipientDeliveries.Type {
	case operations.RecipientDeliveriesTypePending:
		// recipientDeliveries.AICostNotificationRecipientDeliveryPending is populated
	case operations.RecipientDeliveriesTypeDelivered:
		// recipientDeliveries.AICostNotificationRecipientDeliveryDelivered is populated
	case operations.RecipientDeliveriesTypeFailed:
		// recipientDeliveries.AICostNotificationRecipientDeliveryFailed is populated
}
```
