# ElasticEmail::Object::DomainDetails

## Load the model package
```perl
use ElasticEmail::Object::DomainDetails;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | The domain name, e.g. example.com. | 
**is_default** | **boolean** | Whether the account&#39;s default sender uses this domain. | 
**requires_verification** | **boolean** | True while SPF, DKIM or the tracking domain still fail verification; emails from the domain may be delivered poorly until fixed. | 
**has_ever_been_verified** | **boolean** | Whether the domain passed verification at least once. | 
**dns** | [**DomainDnsChecks**](DomainDnsChecks.md) |  | 
**dkim_record** | [**DomainDkimRecord**](DomainDkimRecord.md) |  | [optional] 
**tracking** | [**DomainTracking**](DomainTracking.md) |  | 
**bounces** | [**DomainBounces**](DomainBounces.md) |  | 
**is_marked_for_deletion** | **boolean** | Whether the domain&#39;s HTTPS tracking is scheduled for removal. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


