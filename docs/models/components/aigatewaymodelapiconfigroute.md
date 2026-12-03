# AIGatewayModelAPIConfigRoute

The route of the model.


## Supported Types

### AIGatewayModelRouteConfig

```go
aiGatewayModelAPIConfigRoute := components.CreateAIGatewayModelAPIConfigRouteAIGatewayModelRouteConfig(components.AIGatewayModelRouteConfig{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayModelAPIConfigRoute.Type {
	case components.AIGatewayModelAPIConfigRouteTypeAIGatewayModelRouteConfig:
		// aiGatewayModelAPIConfigRoute.AIGatewayModelRouteConfig is populated
}
```
