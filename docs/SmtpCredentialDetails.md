# ElasticEmail::Object::SmtpCredentialDetails

## Load the model package
```perl
use ElasticEmail::Object::SmtpCredentialDetails;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | The SMTP username, an email address, unique across Elastic Email. Used in the credential&#39;s path. | 
**created_at** | **DATE_TIME** | When the credential was created. | 
**last_used_at** | **DATE_TIME** | When the credential was last used, when it has been. | [optional] 
**expires_at** | **DATE_TIME** | When the credential stops working, when it was given an expiry. | [optional] 
**allowed_ip_ranges** | **ARRAY[string]** | IP addresses and ranges (single address, CIDR or a-b range) the credential can be used from. Empty when it can be used from any address. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


