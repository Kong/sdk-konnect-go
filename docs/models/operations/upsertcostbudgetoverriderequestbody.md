# UpsertCostBudgetOverrideRequestBody


## Supported Types

### AICostAddBudgetOverrideInput

```go
upsertCostBudgetOverrideRequestBody := operations.CreateUpsertCostBudgetOverrideRequestBodyAdd(components.AICostAddBudgetOverrideInput{/* values here */})
```

### AICostSetBudgetOverrideInput

```go
upsertCostBudgetOverrideRequestBody := operations.CreateUpsertCostBudgetOverrideRequestBodySet(components.AICostSetBudgetOverrideInput{/* values here */})
```

### AICostUnlimitedBudgetOverrideInput

```go
upsertCostBudgetOverrideRequestBody := operations.CreateUpsertCostBudgetOverrideRequestBodyUnlimited(components.AICostUnlimitedBudgetOverrideInput{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch upsertCostBudgetOverrideRequestBody.Type {
	case operations.UpsertCostBudgetOverrideRequestBodyTypeAdd:
		// upsertCostBudgetOverrideRequestBody.AICostAddBudgetOverrideInput is populated
	case operations.UpsertCostBudgetOverrideRequestBodyTypeSet:
		// upsertCostBudgetOverrideRequestBody.AICostSetBudgetOverrideInput is populated
	case operations.UpsertCostBudgetOverrideRequestBodyTypeUnlimited:
		// upsertCostBudgetOverrideRequestBody.AICostUnlimitedBudgetOverrideInput is populated
}
```
