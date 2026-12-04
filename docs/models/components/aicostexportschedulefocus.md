# AICostExportScheduleFocus

The FOCUS options of each export, with defaults applied.

`null` unless `dataset` is `focus`.


## Supported Types

### AICostFocusOptions

```go
aiCostExportScheduleFocus := components.CreateAICostExportScheduleFocusAICostFocusOptions(components.AICostFocusOptions{/* values here */})
```

### 

```go
aiCostExportScheduleFocus := components.CreateAICostExportScheduleFocusStr(string{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiCostExportScheduleFocus.Type {
	case components.AICostExportScheduleFocusTypeAICostFocusOptions:
		// aiCostExportScheduleFocus.AICostFocusOptions is populated
	case components.AICostExportScheduleFocusTypeStr:
		// aiCostExportScheduleFocus.Str is populated
}
```
