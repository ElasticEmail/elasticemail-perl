# ElasticEmail::Object::ContactDetails

## Load the model package
```perl
use ElasticEmail::Object::ContactDetails;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**email** | **string** | The contact&#39;s email address. | 
**status** | [**ContactStatus**](ContactStatus.md) |  | 
**marketing_blocked_reason** | **string** | Why the contact&#39;s status stops marketing email, such as campaigns and automations; null when it does not. Only the status is considered here. When an email is sent, it can also be stopped by the account&#39;s block list, its plan, a remediation or the contact&#39;s score. | [optional] 
**transactional_blocked_reason** | **string** | Why the contact&#39;s status stops transactional email; null when it does not. Only the status is considered here, as for marketing email. | [optional] 
**first_name** | **string** | The contact&#39;s first name. | [optional] 
**last_name** | **string** | The contact&#39;s last name. | [optional] 
**custom_fields** | [**ARRAY[ContactCustomField]**](ContactCustomField.md) | The contact&#39;s values for the account&#39;s custom contact fields. | [optional] 
**consent** | [**ContactConsent**](ContactConsent.md) |  | [optional] 
**source** | [**ContactSource**](ContactSource.md) |  | 
**source_info** | **string** | More about where the contact was added from, when recorded. | [optional] 
**date_added** | **DATE_TIME** | When the contact was added. | [optional] 
**date_updated** | **DATE_TIME** | When the contact was last changed. | [optional] 
**status_change_date** | **DATE_TIME** | When the contact&#39;s status last changed. | [optional] 
**activity** | [**ContactActivity**](ContactActivity.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


