# CreateAIGatewayAgentRequestRoute

The route of the agent.


## Supported Types

### AIGatewayRouteConfig

```go
createAIGatewayAgentRequestRoute := components.CreateCreateAIGatewayAgentRequestRouteAIGatewayRouteConfig(components.AIGatewayRouteConfig{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch createAIGatewayAgentRequestRoute.Type {
	case components.CreateAIGatewayAgentRequestRouteTypeAIGatewayRouteConfig:
		// createAIGatewayAgentRequestRoute.AIGatewayRouteConfig is populated
}
```
