# LookupByOIDC

Looks up a principal by an OIDC issuer and claim.


## Fields

| Field                                                                           | Type                                                                            | Required                                                                        | Description                                                                     |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `Type`                                                                          | `string`                                                                        | :heavy_check_mark:                                                              | N/A                                                                             |
| `Issuer`                                                                        | `string`                                                                        | :heavy_check_mark:                                                              | The OIDC issuer URL that issued the claims.                                     |
| `Claim`                                                                         | [components.LookupByOIDCClaim](../../models/components/lookupbyoidcclaim.md)    | :heavy_check_mark:                                                              | The OIDC claim to match: an object with the claim name and the<br/>expected value.<br/> |