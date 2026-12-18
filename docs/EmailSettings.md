# ElasticEmail::Object::EmailSettings

## Load the model package
```perl
use ElasticEmail::Object::EmailSettings;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**requires_email_credits** | **boolean** | Whether the subaccount requires email credits to send. | 
**monthly_refill_credits** | **int** | Credits refilled each month. | 
**daily_send_limit** | **int** | Maximum messages sent per day. | 
**email_size_limit** | **int** | Maximum email size in megabytes. | 
**max_contacts** | **int** | Maximum contacts, or zero to use the parent&#39;s limit. | 
**enable_private_ip_purchase** | **boolean** | Whether the subaccount may purchase a private IP. | 
**pool_name** | **string** | The sending pool name. | 
**valid_sender_domain_only** | **boolean** | Whether sending requires a verified sender domain. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


