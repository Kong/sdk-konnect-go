# AICostBudgetEvent

A budget event records who changed a budget's limits, when, and why, or that its notification rule fired. `kind` tells the shapes apart and fixes which `trigger` values the event takes. Every member is rendered, as `null` where it doesn't apply to the kind.

Later releases add kinds, so a client skips a kind it doesn't know.


## Supported Types

### AICostBudgetOverrideCreatedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideCreated(components.AICostBudgetOverrideCreatedEvent{/* values here */})
```

### AICostBudgetOverrideUpdatedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideUpdated(components.AICostBudgetOverrideUpdatedEvent{/* values here */})
```

### AICostBudgetOverrideEndedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideEnded(components.AICostBudgetOverrideEndedEvent{/* values here */})
```

### AICostBudgetOverrideCancelledEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideCancelled(components.AICostBudgetOverrideCancelledEvent{/* values here */})
```

### AICostBudgetOverrideDeletedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideDeleted(components.AICostBudgetOverrideDeletedEvent{/* values here */})
```

### AICostBudgetOverrideStartedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideStarted(components.AICostBudgetOverrideStartedEvent{/* values here */})
```

### AICostBudgetOverrideExpiredEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventOverrideExpired(components.AICostBudgetOverrideExpiredEvent{/* values here */})
```

### AICostBudgetUpdatedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventBudgetUpdated(components.AICostBudgetUpdatedEvent{/* values here */})
```

### AICostBudgetThresholdCrossedEvent

```go
aiCostBudgetEvent := components.CreateAICostBudgetEventThresholdCrossed(components.AICostBudgetThresholdCrossedEvent{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetEvent.Type {
	case components.AICostBudgetEventTypeOverrideCreated:
		// aiCostBudgetEvent.AICostBudgetOverrideCreatedEvent is populated
	case components.AICostBudgetEventTypeOverrideUpdated:
		// aiCostBudgetEvent.AICostBudgetOverrideUpdatedEvent is populated
	case components.AICostBudgetEventTypeOverrideEnded:
		// aiCostBudgetEvent.AICostBudgetOverrideEndedEvent is populated
	case components.AICostBudgetEventTypeOverrideCancelled:
		// aiCostBudgetEvent.AICostBudgetOverrideCancelledEvent is populated
	case components.AICostBudgetEventTypeOverrideDeleted:
		// aiCostBudgetEvent.AICostBudgetOverrideDeletedEvent is populated
	case components.AICostBudgetEventTypeOverrideStarted:
		// aiCostBudgetEvent.AICostBudgetOverrideStartedEvent is populated
	case components.AICostBudgetEventTypeOverrideExpired:
		// aiCostBudgetEvent.AICostBudgetOverrideExpiredEvent is populated
	case components.AICostBudgetEventTypeBudgetUpdated:
		// aiCostBudgetEvent.AICostBudgetUpdatedEvent is populated
	case components.AICostBudgetEventTypeThresholdCrossed:
		// aiCostBudgetEvent.AICostBudgetThresholdCrossedEvent is populated
}
```
