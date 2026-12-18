# ElasticEmail::Object::MergeFileEmail

## Load the model package
```perl
use ElasticEmail::Object::MergeFileEmail;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**merge_file_name** | **string** | File name of the &#39;files&#39; part that holds the recipients: a CSV with a header row, the email address in the first column, and one column per merge field used in the content as {name}. Every other file is attached. | 
**content** | [**EmailContent**](EmailContent.md) |  | 
**options** | [**EmailOptions**](EmailOptions.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


