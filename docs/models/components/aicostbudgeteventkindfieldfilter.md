# AICostBudgetEventKindFieldFilter

Filters a field by its value with `eq`, `neq`, or `oeq`. Accepts `override_created`, `override_updated`, `override_ended`, `override_cancelled`, `override_deleted`, `override_started`, `override_expired`, `budget_updated`, and `threshold_crossed`. A bare value means `eq`.


## Supported Types

### AICostBudgetEventKind

```go
aiCostBudgetEventKindFieldFilter := components.CreateAICostBudgetEventKindFieldFilterAICostBudgetEventKind(components.AICostBudgetEventKind{/* values here */})
```

### AICostBudgetEventKindFieldEqualsFilter

```go
aiCostBudgetEventKindFieldFilter := components.CreateAICostBudgetEventKindFieldFilterAICostBudgetEventKindFieldEqualsFilter(components.AICostBudgetEventKindFieldEqualsFilter{/* values here */})
```

### AICostBudgetEventKindFieldNEQFilter

```go
aiCostBudgetEventKindFieldFilter := components.CreateAICostBudgetEventKindFieldFilterAICostBudgetEventKindFieldNEQFilter(components.AICostBudgetEventKindFieldNEQFilter{/* values here */})
```

### StringFieldOEQFilter

```go
aiCostBudgetEventKindFieldFilter := components.CreateAICostBudgetEventKindFieldFilterStringFieldOEQFilter(components.StringFieldOEQFilter{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetEventKindFieldFilter.Type {
	case components.AICostBudgetEventKindFieldFilterTypeAICostBudgetEventKind:
		// aiCostBudgetEventKindFieldFilter.AICostBudgetEventKind is populated
	case components.AICostBudgetEventKindFieldFilterTypeAICostBudgetEventKindFieldEqualsFilter:
		// aiCostBudgetEventKindFieldFilter.AICostBudgetEventKindFieldEqualsFilter is populated
	case components.AICostBudgetEventKindFieldFilterTypeAICostBudgetEventKindFieldNEQFilter:
		// aiCostBudgetEventKindFieldFilter.AICostBudgetEventKindFieldNEQFilter is populated
	case components.AICostBudgetEventKindFieldFilterTypeStringFieldOEQFilter:
		// aiCostBudgetEventKindFieldFilter.StringFieldOEQFilter is populated
}
```
