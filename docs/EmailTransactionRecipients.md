# ElasticEmail::Object::EmailTransactionRecipients

## Load the model package
```perl
use ElasticEmail::Object::EmailTransactionRecipients;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pending** | **ARRAY[string]** | Recipients still waiting to be sent or retried. | 
**delivered** | **ARRAY[string]** | Recipients that were delivered. | 
**opened** | **ARRAY[string]** | Recipients that opened the email. | 
**clicked** | **ARRAY[string]** | Recipients that clicked a link. | 
**unsubscribed** | **ARRAY[string]** | Recipients that unsubscribed. | 
**abuse_reports** | **ARRAY[string]** | Recipients that reported the email as spam. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


