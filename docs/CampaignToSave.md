# ElasticEmail::Object::CampaignToSave

## Load the model package
```perl
use ElasticEmail::Object::CampaignToSave;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | Campaign name. It is required when creating; on an update it must be omitted or equal the path name, because v5 does not rename campaigns. | [optional] 
**status** | [**CampaignStatus**](CampaignStatus.md) |  | 
**recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  | 
**excluded_recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  | [optional] 
**options** | [**CampaignOptions**](CampaignOptions.md) |  | [optional] 
**content** | [**ARRAY[CampaignContent]**](CampaignContent.md) | Email content variants. At least one item is required. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


