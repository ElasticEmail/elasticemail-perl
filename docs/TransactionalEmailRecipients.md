# ElasticEmail::Object::TransactionalEmailRecipients

## Load the model package
```perl
use ElasticEmail::Object::TransactionalEmailRecipients;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**to** | **ARRAY[string]** | Addresses the email is sent to, e.g. anna@example.org. At least one is required. | 
**cc** | **ARRAY[string]** | Addresses copied in, visible to every recipient. | [optional] 
**bcc** | **ARRAY[string]** | Addresses copied in without the other recipients seeing them. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


