# LookupPrincipalBody

The request payload for looking up a principal by identity.
The lookup is read-only and resolves at most one principal.



## Fields

| Field                                                                                                             | Type                                                                                                              | Required                                                                                                          | Description                                                                                                       |
| ----------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| `FetchBy`                                                                                                         | [components.LookupBy](../../models/components/lookupby.md)                                                        | :heavy_check_mark:                                                                                                | The identity used to look up a principal. The `type` field<br/>determines the identity kind and the required fields.<br/> |