# ElasticEmail::Object::CampaignDetails

## Load the model package
```perl
use ElasticEmail::Object::CampaignDetails;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | The campaign&#39;s unique name. | 
**status** | [**CampaignStatus**](CampaignStatus.md) |  | 
**recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  | 
**excluded_recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  | [optional] 
**options** | [**CampaignOptions**](CampaignOptions.md) |  | 
**content** | [**ARRAY[CampaignContent]**](CampaignContent.md) | Email content variants. Multiple variants create a split campaign. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


