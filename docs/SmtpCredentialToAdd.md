# ElasticEmail::Object::SmtpCredentialToAdd

## Load the model package
```perl
use ElasticEmail::Object::SmtpCredentialToAdd;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | The SMTP username: a valid email address, at most 100 characters, that no credential anywhere on Elastic Email uses yet. | 
**expires_at** | **DATE_TIME** | When the credential stops working, in UTC; it must be in the future. Left out, it works until it is deleted. | [optional] 
**allowed_ip_ranges** | **ARRAY[string]** | IP addresses and ranges (single address, CIDR or a-b range) the credential can be used from. Left out or empty, it can be used from any address. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


