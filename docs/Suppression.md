# ElasticEmail::Object::Suppression

## Load the model package
```perl
use ElasticEmail::Object::Suppression;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**email** | **string** | Suppressed email address. | 
**type** | [**SuppressionType**](SuppressionType.md) |  | 
**friendly_error_message** | **string** | Explanation recorded when the address was suppressed, when available. | [optional] 
**error_code** | **int** | SMTP error code that caused a bounce, when available. | [optional] 
**date_updated** | **DATE_TIME** | When the suppression was last changed. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


