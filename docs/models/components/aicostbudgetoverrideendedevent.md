# AICostBudgetOverrideEndedEvent

The stop of an active override. `trigger` tells what stopped it.


## Supported Types

### AICostBudgetOverrideEndedEventByEndOperation

```go
aiCostBudgetOverrideEndedEvent := components.CreateAICostBudgetOverrideEndedEventManual(components.AICostBudgetOverrideEndedEventByEndOperation{/* values here */})
```

### AICostBudgetOverrideEndedEventByBudgetReplacement

```go
aiCostBudgetOverrideEndedEvent := components.CreateAICostBudgetOverrideEndedEventBudgetRedefined(components.AICostBudgetOverrideEndedEventByBudgetReplacement{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetOverrideEndedEvent.Type {
	case components.AICostBudgetOverrideEndedEventTypeManual:
		// aiCostBudgetOverrideEndedEvent.AICostBudgetOverrideEndedEventByEndOperation is populated
	case components.AICostBudgetOverrideEndedEventTypeBudgetRedefined:
		// aiCostBudgetOverrideEndedEvent.AICostBudgetOverrideEndedEventByBudgetReplacement is populated
}
```
