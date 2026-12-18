# ElasticEmail::Object::CampaignOptions

## Load the model package
```perl
use ElasticEmail::Object::CampaignOptions;
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**delivery_optimization** | [**CampaignDeliveryOptimization**](CampaignDeliveryOptimization.md) |  | [optional] 
**track_opens** | **boolean** | Whether open tracking is enabled. Null uses the account default. | [optional] 
**track_clicks** | **boolean** | Whether click tracking is enabled. Null uses the account default. | [optional] 
**schedule_for** | **DATE_TIME** | UTC date and time to send this campaign, when scheduled. | [optional] 
**trigger_frequency** | **double** | Minutes between recurring sends. Defaults to 0 when omitted. | [optional] 
**trigger_count** | **int** | Number of recurring sends. Defaults to 1 when omitted. | [optional] 
**split_options** | [**CampaignSplitOptions**](CampaignSplitOptions.md) |  | [optional] 
**send_at_local_time** | **boolean** | Whether each recipient receives the email at its local time. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


