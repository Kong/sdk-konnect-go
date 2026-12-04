# AICostExport2Focus

The FOCUS options of the export, with defaults applied.

`null` unless `dataset` is `focus`.


## Supported Types

### AICostFocusOptions

```go
aiCostExport2Focus := components.CreateAICostExport2FocusAICostFocusOptions(components.AICostFocusOptions{/* values here */})
```

### 

```go
aiCostExport2Focus := components.CreateAICostExport2FocusStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostExport2Focus.Type {
	case components.AICostExport2FocusTypeAICostFocusOptions:
		// aiCostExport2Focus.AICostFocusOptions is populated
	case components.AICostExport2FocusTypeStr:
		// aiCostExport2Focus.Str is populated
}
```
