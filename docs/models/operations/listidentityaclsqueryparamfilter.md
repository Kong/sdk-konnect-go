# ListIdentityAclsQueryParamFilter

Filter ACLs by field. Supported filter fields:

- `display_name`: exact match or contains. Example: `filter[display_name]="model-access"` or `filter[display_name][contains]="model-access"`

- `id`: exact match. Example: `filter[id]="<uuid>"`

- `anchor_id`: exact match on the anchored principal's id. `filter[anchor_id]=null` matches the ACLs with no anchor id: the org-wide and type-wide ones, and raw ACLs. `filter[anchor_id][neq]=null` matches the ones anchored to an id. `[neq]` accepts only `null`. Examples: `filter[anchor_id]="<uuid>"` or `filter[anchor_id]=null`

- `anchor_type`: exact match on one or more anchor types. Accepted values are the `AclAnchor` types: `group`, `user`, `agent`, `project`, `principal`. `filter[anchor_type]=null` matches the un-anchored ACLs; otherwise they are not returned. Example: `filter[anchor_type]=group` or `filter[anchor_type][oeq]=user,agent`

- `effect`: exact match on the ACL effect. Accepted values are the `AclEffect` values: `allow`, `deny`. Raw ACLs have no effect and are not returned. Example: `filter[effect]=deny`

- `labels.<key>`: exact match on a specific label key. Example: `filter[labels.env]="prod"`



## Fields

| Field                                                                                               | Type                                                                                                | Required                                                                                            | Description                                                                                         |
| --------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| `DisplayName`                                                                                       | [*components.LegacyStringFieldFilter](../../models/components/legacystringfieldfilter.md)           | :heavy_minus_sign:                                                                                  | Filter using **one** of the following operators: `eq`, `contains`                                   |
| `ID`                                                                                                | [*components.StringFieldEqualsFilter](../../models/components/stringfieldequalsfilter.md)           | :heavy_minus_sign:                                                                                  | Filters on the given string field value by exact match.                                             |
| `AnchorID`                                                                                          | [*operations.AnchorID](../../models/operations/anchorid.md)                                         | :heavy_minus_sign:                                                                                  | Filter using **one** of the following operators: `eq`, `neq`                                        |
| `AnchorType`                                                                                        | [*operations.AnchorType](../../models/operations/anchortype.md)                                     | :heavy_minus_sign:                                                                                  | Filter using **one** of the following operators: `eq`, `oeq`                                        |
| `Effect`                                                                                            | [*components.StringFieldEqualsFilter](../../models/components/stringfieldequalsfilter.md)           | :heavy_minus_sign:                                                                                  | Filters on the given string field value by exact match.                                             |
| `Labels`                                                                                            | map[string][components.StringFieldEqualsFilter](../../models/components/stringfieldequalsfilter.md) | :heavy_minus_sign:                                                                                  | N/A                                                                                                 |