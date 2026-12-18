# ElasticEmail::Object::SubaccountDetails

## Load the model package
```perl
use ElasticEmail::Object::SubaccountDetails;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**public_account_id** | **string** | The public identifier of the subaccount. | 
**email** | **string** | The subaccount&#39;s email address. | 
**status** | [**SubaccountStatus**](SubaccountStatus.md) |  | 
**email_credits** | **int** | The number of email credits available to the subaccount. | 
**total_emails_sent** | **int** | The total number of emails sent by the subaccount. | 
**contacts_count** | **int** | The number of contacts stored by the subaccount. | 
**last_activity** | **DATE_TIME** | The most recent account activity. | 
**reputation** | **double** | The subaccount&#39;s reputation score. | 
**email_settings** | [**EmailSettings**](EmailSettings.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


