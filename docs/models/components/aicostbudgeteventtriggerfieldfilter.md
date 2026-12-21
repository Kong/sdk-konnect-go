# AICostBudgetEventTriggerFieldFilter

Filters a field by its value with `eq`, `neq`, or `oeq`. Accepts `manual`, `schedule`, `budget_redefined`, `budget_deleted`, and `threshold`. A bare value means `eq`.


## Supported Types

### AICostBudgetEventTrigger

```go
aiCostBudgetEventTriggerFieldFilter := components.CreateAICostBudgetEventTriggerFieldFilterAICostBudgetEventTrigger(components.AICostBudgetEventTrigger{/* values here */})
```

### AICostBudgetEventTriggerFieldEqualsFilter

```go
aiCostBudgetEventTriggerFieldFilter := components.CreateAICostBudgetEventTriggerFieldFilterAICostBudgetEventTriggerFieldEqualsFilter(components.AICostBudgetEventTriggerFieldEqualsFilter{/* values here */})
```

### AICostBudgetEventTriggerFieldNEQFilter

```go
aiCostBudgetEventTriggerFieldFilter := components.CreateAICostBudgetEventTriggerFieldFilterAICostBudgetEventTriggerFieldNEQFilter(components.AICostBudgetEventTriggerFieldNEQFilter{/* values here */})
```

### StringFieldOEQFilter

```go
aiCostBudgetEventTriggerFieldFilter := components.CreateAICostBudgetEventTriggerFieldFilterStringFieldOEQFilter(components.StringFieldOEQFilter{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetEventTriggerFieldFilter.Type {
	case components.AICostBudgetEventTriggerFieldFilterTypeAICostBudgetEventTrigger:
		// aiCostBudgetEventTriggerFieldFilter.AICostBudgetEventTrigger is populated
	case components.AICostBudgetEventTriggerFieldFilterTypeAICostBudgetEventTriggerFieldEqualsFilter:
		// aiCostBudgetEventTriggerFieldFilter.AICostBudgetEventTriggerFieldEqualsFilter is populated
	case components.AICostBudgetEventTriggerFieldFilterTypeAICostBudgetEventTriggerFieldNEQFilter:
		// aiCostBudgetEventTriggerFieldFilter.AICostBudgetEventTriggerFieldNEQFilter is populated
	case components.AICostBudgetEventTriggerFieldFilterTypeStringFieldOEQFilter:
		// aiCostBudgetEventTriggerFieldFilter.StringFieldOEQFilter is populated
}
```
