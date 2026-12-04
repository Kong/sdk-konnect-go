# UpdateGroupKeyRequest


## Fields

| Field                                                                          | Type                                                                           | Required                                                                       | Description                                                                    |
| ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ |
| `DirectoryID`                                                                  | `string`                                                                       | :heavy_check_mark:                                                             | ID of the directory                                                            |
| `GroupID`                                                                      | `string`                                                                       | :heavy_check_mark:                                                             | Unique identifier of the group (UUID format)                                   |
| `APIKeyID`                                                                     | `string`                                                                       | :heavy_check_mark:                                                             | Unique identifier of the API key (UUID format)                                 |
| `UpdateGroupKeyBody`                                                           | [components.UpdateGroupKeyBody](../../models/components/updategroupkeybody.md) | :heavy_check_mark:                                                             | Key to be updated                                                              |