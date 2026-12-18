# ElasticEmail::Object::ContactToAdd

## Load the model package
```perl
use ElasticEmail::Object::ContactToAdd;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**email** | **string** | The contact&#39;s email address. | 
**status** | [**ContactStatus**](ContactStatus.md) |  | [optional] 
**first_name** | **string** | The contact&#39;s first name. | [optional] 
**last_name** | **string** | The contact&#39;s last name. | [optional] 
**custom_fields** | [**ARRAY[ContactCustomField]**](ContactCustomField.md) | Values for the account&#39;s custom contact fields. Fields the account does not have are ignored. | [optional] 
**consent** | [**ContactConsent**](ContactConsent.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


