# ElasticEmail::Object::EmailVerification

## Load the model package
```perl
use ElasticEmail::Object::EmailVerification;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**account** | **string** | Local part of the verified address. | 
**domain** | **string** | Domain part of the verified address. | 
**email** | **string** | Full address that was verified. | 
**suggested_spelling** | **string** | Suggested correction when the address may contain a spelling mistake. | [optional] 
**disposable** | **boolean** | Whether the address has a temporary domain. | 
**role** | **boolean** | Whether the address is a role address, such as info@. | 
**reason** | **string** | Reasons contributing to the verification result. | 
**date_added** | **DATE_TIME** | UTC time at which the verification was recorded. | 
**result** | [**EmailVerificationStatus**](EmailVerificationStatus.md) |  | 
**predicted_score** | **double** | Predicted deliverability score. | 
**predicted_status** | [**EmailPredictedVerificationStatus**](EmailPredictedVerificationStatus.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


