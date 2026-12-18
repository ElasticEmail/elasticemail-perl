# ElasticEmail::Object::TemplateDetails

## Load the model package
```perl
use ElasticEmail::Object::TemplateDetails;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**template_type** | [**TemplateType**](TemplateType.md) |  | 
**name** | **string** | The unique template name on this account. | 
**date_added** | **DATE_TIME** | When the template was created. | 
**subject** | **string** | The email subject, when one is set. | [optional] 
**body** | [**ARRAY[TemplateBodyPart]**](TemplateBodyPart.md) | The HTML, CSS, plain-text and AMP body parts, when set. | [optional] 
**template_scope** | [**TemplateScope**](TemplateScope.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


