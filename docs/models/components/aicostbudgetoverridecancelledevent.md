# AICostBudgetOverrideCancelledEvent

The cancellation of a scheduled override. `trigger` tells what stopped it.


## Supported Types

### AICostBudgetOverrideCancelledEventByEndOperation

```go
aiCostBudgetOverrideCancelledEvent := components.CreateAICostBudgetOverrideCancelledEventManual(components.AICostBudgetOverrideCancelledEventByEndOperation{/* values here */})
```

### AICostBudgetOverrideCancelledEventByBudgetReplacement

```go
aiCostBudgetOverrideCancelledEvent := components.CreateAICostBudgetOverrideCancelledEventBudgetRedefined(components.AICostBudgetOverrideCancelledEventByBudgetReplacement{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetOverrideCancelledEvent.Type {
	case components.AICostBudgetOverrideCancelledEventTypeManual:
		// aiCostBudgetOverrideCancelledEvent.AICostBudgetOverrideCancelledEventByEndOperation is populated
	case components.AICostBudgetOverrideCancelledEventTypeBudgetRedefined:
		// aiCostBudgetOverrideCancelledEvent.AICostBudgetOverrideCancelledEventByBudgetReplacement is populated
}
```
