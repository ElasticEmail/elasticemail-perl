# ElasticEmail::Object::SmtpCredentialChanges

## Load the model package
```perl
use ElasticEmail::Object::SmtpCredentialChanges;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | New SMTP username, a valid email address no credential anywhere on Elastic Email uses yet. SMTP clients must be reconfigured with it. Left out or null keeps the current one. | [optional] 
**expires_at** | **DATE_TIME** | New expiry, in UTC, in the future. Left out or null keeps the current one; use RemoveExpiry to remove it. | [optional] 
**remove_expiry** | **boolean** | True to remove the expiry, so the credential works until it is deleted. Cannot be combined with ExpiresAt. | [optional] 
**allowed_ip_ranges** | **ARRAY[string]** | IP addresses and ranges the credential can be used from from now on, replacing the current ones. An empty list lets it be used from any address; left out or null keeps the current ones. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


