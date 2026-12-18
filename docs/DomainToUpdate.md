# ElasticEmail::Object::DomainToUpdate

## Load the model package
```perl
use ElasticEmail::Object::DomainToUpdate;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**uses_verp** | **boolean** | Whether bounces for this domain are returned to a VERP address rather than the sender. | [optional] 
**custom_bounces_domain** | **string** | Domain that bounces are addressed to, e.g. bounces.example.com. Null leaves it unset. | [optional] 
**is_custom_bounces_domain_default** | **boolean** | Whether the custom bounces domain is used by default. | [optional] 
**certificate_status** | [**DomainCertificateStatus**](DomainCertificateStatus.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


