# ElasticEmail::Object::EmailMessage

## Load the model package
```perl
use ElasticEmail::Object::EmailMessage;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**message_id** | **string** | The email&#39;s message id. | 
**transaction_id** | **string** | The send it belongs to. | 
**from** | **string** | The sender. | [optional] 
**envelope_from** | **string** | The envelope (return-path) sender. | [optional] 
**to** | **string** | The recipient. | 
**subject** | **string** | The subject line. | [optional] 
**body** | **string** | The body as HTML. | [optional] 
**status** | [**EmailMessageStatus**](EmailMessageStatus.md) |  | 
**status_changed_at** | **DATE_TIME** | When the status last changed. | 
**sent_at** | **DATE_TIME** | When the email was sent, once it has been. | [optional] 
**opened_at** | **DATE_TIME** | When the email was first opened, if it has been. | [optional] 
**clicked_at** | **DATE_TIME** | When a link in the email was first clicked, if one has been. | [optional] 
**error** | **string** | Why the email was not delivered, when it was not. | [optional] 
**attachments** | [**ARRAY[EmailMessageAttachment]**](EmailMessageAttachment.md) | The files the email carried. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


