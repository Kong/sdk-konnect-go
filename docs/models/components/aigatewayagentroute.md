# AIGatewayAgentRoute

The route of the agent.


## Supported Types

### AIGatewayRouteConfig

```go
aiGatewayAgentRoute := components.CreateAIGatewayAgentRouteAIGatewayRouteConfig(components.AIGatewayRouteConfig{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayAgentRoute.Type {
	case components.AIGatewayAgentRouteTypeAIGatewayRouteConfig:
		// aiGatewayAgentRoute.AIGatewayRouteConfig is populated
}
```
