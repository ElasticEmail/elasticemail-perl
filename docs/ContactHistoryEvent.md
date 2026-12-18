# ElasticEmail::Object::ContactHistoryEvent

## Load the model package
```perl
use ElasticEmail::Object::ContactHistoryEvent;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**event_type** | [**ContactHistoryEventType**](ContactHistoryEventType.md) |  | 
**event_date** | **DATE_TIME** | When it happened. | 
**channel_name** | **string** | The name of the channel or campaign of the email the event concerns, when there is one. | [optional] 
**template_name** | **string** | The name of the template of the email the event concerns, when it is known. | [optional] 
**ip_address** | **string** | The IP address the event came from, when recorded. | [optional] 
**country** | **string** | The country the event came from, when known. | [optional] 
**data** | **string** | More about the event, when recorded. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


