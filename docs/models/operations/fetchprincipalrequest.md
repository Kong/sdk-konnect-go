# FetchPrincipalRequest


## Fields

| Field                                                                            | Type                                                                             | Required                                                                         | Description                                                                      |
| -------------------------------------------------------------------------------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------------------- |
| `DirectoryID`                                                                    | `string`                                                                         | :heavy_check_mark:                                                               | ID of the directory                                                              |
| `IncludeInactive`                                                                | `*bool`                                                                          | :heavy_minus_sign:                                                               | When true, inactive (deactivated) principals also resolve. Defaults to false.<br/> |
| `LookupPrincipalBody`                                                            | [components.LookupPrincipalBody](../../models/components/lookupprincipalbody.md) | :heavy_check_mark:                                                               | Lookup request for resolving a principal by identity                             |