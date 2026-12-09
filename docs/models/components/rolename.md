# RoleName

The desired role.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.RoleNameAdmin

// Open enum: custom values can be created with a direct type cast
custom := components.RoleName("custom_value")
```


## Values

| Name                                   | Value                                  |
| -------------------------------------- | -------------------------------------- |
| `RoleNameAdmin`                        | Admin                                  |
| `RoleNameAiGatewaysAdmin`              | AI Gateways Admin                      |
| `RoleNameAiGatewaysCreator`            | AI Gateways Creator                    |
| `RoleNameAiGatewaysViewer`             | AI Gateways Viewer                     |
| `RoleNameAppearanceMaintainer`         | Appearance Maintainer                  |
| `RoleNameApplicationRegistration`      | Application Registration               |
| `RoleNameCertificateAdmin`             | Certificate Admin                      |
| `RoleNameCloudGatewayClusterAdmin`     | Cloud Gateway Cluster Admin            |
| `RoleNameCloudGatewayClusterViewer`    | Cloud Gateway Cluster Viewer           |
| `RoleNameConsumerAdmin`                | Consumer Admin                         |
| `RoleNameConnector`                    | Connector                              |
| `RoleNameCreator`                      | Creator                                |
| `RoleNameDebugSessionCreator`          | Debug Session Creator                  |
| `RoleNameDeployer`                     | Deployer                               |
| `RoleNameDiscoveryAdmin`               | Discovery Admin                        |
| `RoleNameDiscoveryViewer`              | Discovery Viewer                       |
| `RoleNameEditor`                       | Editor                                 |
| `RoleNameGatewayServiceAdmin`          | Gateway Service Admin                  |
| `RoleNameIntegrationAdmin`             | Integration Admin                      |
| `RoleNameIntegrationViewer`            | Integration Viewer                     |
| `RoleNameKeyAdmin`                     | Key Admin                              |
| `RoleNameMaintainer`                   | Maintainer                             |
| `RoleNameModelAdmin`                   | Model Admin                            |
| `RoleNameModelCreator`                 | Model Creator                          |
| `RoleNameModelViewer`                  | Model Viewer                           |
| `RoleNameNetworkAdmin`                 | Network Admin                          |
| `RoleNameNetworkCreator`               | Network Creator                        |
| `RoleNameNetworkViewer`                | Network Viewer                         |
| `RoleNamePluginAdmin`                  | Plugin Admin                           |
| `RoleNamePluginsAdmin`                 | Plugins Admin                          |
| `RoleNameProductPublisher`             | Product Publisher                      |
| `RoleNamePublisher`                    | Publisher                              |
| `RoleNameRouteAdmin`                   | Route Admin                            |
| `RoleNameSniAdmin`                     | SNI Admin                              |
| `RoleNameScorecardAdmin`               | Scorecard Admin                        |
| `RoleNameScorecardViewer`              | Scorecard Viewer                       |
| `RoleNameServiceAdmin`                 | Service Admin                          |
| `RoleNameServiceCreator`               | Service Creator                        |
| `RoleNameServiceViewer`                | Service Viewer                         |
| `RoleNameUpstreamAdmin`                | Upstream Admin                         |
| `RoleNameVaultAdmin`                   | Vault Admin                            |
| `RoleNameViewer`                       | Viewer                                 |
| `RoleNameWorkspaceAdmin`               | Workspace Admin                        |
| `RoleNameWorkspaceCertificateAdmin`    | Workspace Certificate Admin            |
| `RoleNameWorkspaceConsumerAdmin`       | Workspace Consumer Admin               |
| `RoleNameWorkspaceCreator`             | Workspace Creator                      |
| `RoleNameWorkspaceDeployer`            | Workspace Deployer                     |
| `RoleNameWorkspaceGatewayServiceAdmin` | Workspace Gateway Service Admin        |
| `RoleNameWorkspaceKeyAdmin`            | Workspace Key Admin                    |
| `RoleNameWorkspacePluginAdmin`         | Workspace Plugin Admin                 |
| `RoleNameWorkspaceRouteAdmin`          | Workspace Route Admin                  |
| `RoleNameWorkspaceSniAdmin`            | Workspace SNI Admin                    |
| `RoleNameWorkspaceUpstreamAdmin`       | Workspace Upstream Admin               |
| `RoleNameWorkspaceVaultAdmin`          | Workspace Vault Admin                  |
| `RoleNameWorkspaceViewer`              | Workspace Viewer                       |
| `RoleNameRegistrationApprover`         | Registration Approver                  |
| `RoleNameContentEditor`                | Content Editor                         |
| `RoleNameAddOnAdmin`                   | Add On Admin                           |
| `RoleNameAddOnViewer`                  | Add On Viewer                          |