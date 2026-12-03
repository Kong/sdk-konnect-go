# UpdateAIGatewayAgentRequestRoute

The route of the agent.


## Supported Types

### AIGatewayRouteConfig

```go
updateAIGatewayAgentRequestRoute := components.CreateUpdateAIGatewayAgentRequestRouteAIGatewayRouteConfig(components.AIGatewayRouteConfig{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch updateAIGatewayAgentRequestRoute.Type {
	case components.UpdateAIGatewayAgentRequestRouteTypeAIGatewayRouteConfig:
		// updateAIGatewayAgentRequestRoute.AIGatewayRouteConfig is populated
}
```
