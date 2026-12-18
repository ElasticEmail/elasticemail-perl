# ElasticEmail::Object::CampaignContent

## Load the model package
```perl
use ElasticEmail::Object::CampaignContent;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pool_name** | **string** | Account pool used to send this content, when one is selected. | [optional] 
**from** | **string** | Verified sender address, optionally with a display name. | 
**reply_to** | **string** | Reply-to address, optionally with a display name. | [optional] 
**subject** | **string** | Email subject line. | [optional] 
**template_name** | **string** | Existing template name to apply, when one is selected. | [optional] 
**attach_files** | **ARRAY[string]** | Previously uploaded files to include as attachments. | [optional] 
**utm** | [**CampaignUtm**](CampaignUtm.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


