# CreateCostBudgetOverrideRequestBody


## Supported Types

### AICostAddBudgetOverrideInput

```go
createCostBudgetOverrideRequestBody := operations.CreateCreateCostBudgetOverrideRequestBodyAdd(components.AICostAddBudgetOverrideInput{/* values here */})
```

### AICostSetBudgetOverrideInput

```go
createCostBudgetOverrideRequestBody := operations.CreateCreateCostBudgetOverrideRequestBodySet(components.AICostSetBudgetOverrideInput{/* values here */})
```

### AICostUnlimitedBudgetOverrideInput

```go
createCostBudgetOverrideRequestBody := operations.CreateCreateCostBudgetOverrideRequestBodyUnlimited(components.AICostUnlimitedBudgetOverrideInput{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch createCostBudgetOverrideRequestBody.Type {
	case operations.CreateCostBudgetOverrideRequestBodyTypeAdd:
		// createCostBudgetOverrideRequestBody.AICostAddBudgetOverrideInput is populated
	case operations.CreateCostBudgetOverrideRequestBodyTypeSet:
		// createCostBudgetOverrideRequestBody.AICostSetBudgetOverrideInput is populated
	case operations.CreateCostBudgetOverrideRequestBodyTypeUnlimited:
		// createCostBudgetOverrideRequestBody.AICostUnlimitedBudgetOverrideInput is populated
}
```
