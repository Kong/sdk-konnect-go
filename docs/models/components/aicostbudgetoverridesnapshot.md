# AICostBudgetOverrideSnapshot

The members of an override that a change can affect, at one side of the change. `effect` selects the money field, as on the override.


## Supported Types

### AICostAddBudgetOverrideSnapshot

```go
aiCostBudgetOverrideSnapshot := components.CreateAICostBudgetOverrideSnapshotAdd(components.AICostAddBudgetOverrideSnapshot{/* values here */})
```

### AICostSetBudgetOverrideSnapshot

```go
aiCostBudgetOverrideSnapshot := components.CreateAICostBudgetOverrideSnapshotSet(components.AICostSetBudgetOverrideSnapshot{/* values here */})
```

### AICostUnlimitedBudgetOverrideSnapshot

```go
aiCostBudgetOverrideSnapshot := components.CreateAICostBudgetOverrideSnapshotUnlimited(components.AICostUnlimitedBudgetOverrideSnapshot{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostBudgetOverrideSnapshot.Type {
	case components.AICostBudgetOverrideSnapshotTypeAdd:
		// aiCostBudgetOverrideSnapshot.AICostAddBudgetOverrideSnapshot is populated
	case components.AICostBudgetOverrideSnapshotTypeSet:
		// aiCostBudgetOverrideSnapshot.AICostSetBudgetOverrideSnapshot is populated
	case components.AICostBudgetOverrideSnapshotTypeUnlimited:
		// aiCostBudgetOverrideSnapshot.AICostUnlimitedBudgetOverrideSnapshot is populated
}
```
