# ElasticEmail::Object::MessageEvent

## Load the model package
```perl
use ElasticEmail::Object::MessageEvent;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | [**EventType**](EventType.md) |  | 
**date** | **DATE_TIME** | UTC time at which the event was recorded. | 
**next_try_on** | **DATE_TIME** | UTC time at which a temporarily failed delivery will be retried. | [optional] 
**message** | **string** | Error or bounce detail when the event includes one. | [optional] 
**to** | **string** | Recipient address associated with the event. | [optional] 
**message_category** | [**EventMessageCategory**](EventMessageCategory.md) |  | [optional] 
**ip_address** | **string** | Sending IP address, when the event records one. | [optional] 
**pool_name** | **string** | Name of the sending pool, when the event records one. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


