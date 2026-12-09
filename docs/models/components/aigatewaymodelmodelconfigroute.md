# AIGatewayModelModelConfigRoute

The route of the model.


## Supported Types

### AIGatewayModelRouteConfig

```go
aiGatewayModelModelConfigRoute := components.CreateAIGatewayModelModelConfigRouteAIGatewayModelRouteConfig(components.AIGatewayModelRouteConfig{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayModelModelConfigRoute.Type {
	case components.AIGatewayModelModelConfigRouteTypeAIGatewayModelRouteConfig:
		// aiGatewayModelModelConfigRoute.AIGatewayModelRouteConfig is populated
}
```
