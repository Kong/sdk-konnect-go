# LookupByCPConsumer

Looks up a principal by a Kong consumer identity in a control plane.
The control plane ID is part of the lookup because this endpoint has
no control-plane context of its own.



## Fields

| Field                                                                                                            | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `Type`                                                                                                           | `string`                                                                                                         | :heavy_check_mark:                                                                                               | N/A                                                                                                              |
| `ControlPlaneID`                                                                                                 | `string`                                                                                                         | :heavy_check_mark:                                                                                               | The control plane the consumer belongs to.                                                                       |
| `ConsumerID`                                                                                                     | `string`                                                                                                         | :heavy_check_mark:                                                                                               | The unique identifier of the Kong consumer.                                                                      |
| `WorkspaceID`                                                                                                    | `*string`                                                                                                        | :heavy_minus_sign:                                                                                               | The workspace within the control plane. When omitted, the lookup<br/>matches a consumer identity with no workspace.<br/> |