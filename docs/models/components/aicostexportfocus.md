# AICostExportFocus

The FOCUS options of the export, with defaults applied.

`null` unless `dataset` is `focus`.


## Supported Types

### AICostFocusOptions

```go
aiCostExportFocus := components.CreateAICostExportFocusAICostFocusOptions(components.AICostFocusOptions{/* values here */})
```

### 

```go
aiCostExportFocus := components.CreateAICostExportFocusStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostExportFocus.Type {
	case components.AICostExportFocusTypeAICostFocusOptions:
		// aiCostExportFocus.AICostFocusOptions is populated
	case components.AICostExportFocusTypeStr:
		// aiCostExportFocus.Str is populated
}
```
