# ElasticEmail::Object::MessageEventHistory

## Load the model package
```perl
use ElasticEmail::Object::MessageEventHistory;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**message_id** | **string** | The message identifier that was read. | 
**transaction_id** | **string** | The transaction that sent this message, when retained event records identify it. | [optional] 
**events** | [**ARRAY[MessageEvent]**](MessageEvent.md) | Every retained public event for this recipient, in chronological order. | 
**event_horizon** | [**EventHorizon**](EventHorizon.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


