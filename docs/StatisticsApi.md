# ElasticEmail::StatisticsApi

## Load the API package
```perl
use ElasticEmail::Object::StatisticsApi;
```

All URIs are relative to *https://api.elasticemail.com/v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**statistics_campaigns_by_name_get**](StatisticsApi.md#statistics_campaigns_by_name_get) | **GET** /statistics/campaigns/{name} | Load Campaign Statistics
[**statistics_campaigns_get**](StatisticsApi.md#statistics_campaigns_get) | **GET** /statistics/campaigns | List Campaign Statistics
[**statistics_channels_by_name_get**](StatisticsApi.md#statistics_channels_by_name_get) | **GET** /statistics/channels/{name} | Load Channel Statistics
[**statistics_channels_get**](StatisticsApi.md#statistics_channels_get) | **GET** /statistics/channels | List Channel Statistics
[**statistics_get**](StatisticsApi.md#statistics_get) | **GET** /statistics | Load Account Statistics


# **statistics_campaigns_by_name_get**
> ChannelStatisticsSummaryApi5Envelope statistics_campaigns_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load Campaign Statistics

Returns delivery and engagement totals for one campaign. Required Access Level: ViewChannels

### Example
```perl
use Data::Dumper;
use ElasticEmail::StatisticsApi;
my $api_instance = ElasticEmail::StatisticsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the campaign to retrieve.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->statistics_campaigns_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling StatisticsApi->statistics_campaigns_by_name_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the campaign to retrieve. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ChannelStatisticsSummaryApi5Envelope**](ChannelStatisticsSummaryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statistics_campaigns_get**
> ChannelStatisticsSummaryListApi5Envelope statistics_campaigns_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Campaign Statistics

Returns statistics for the account's campaigns. Follow the page.next operation when page.has_more is true. Required Access Level: ViewChannels

### Example
```perl
use Data::Dumper;
use ElasticEmail::StatisticsApi;
my $api_instance = ElasticEmail::StatisticsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $limit = 50; # int | How many campaign statistics to return.
my $offset = 0; # int | How many campaign statistics to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->statistics_campaigns_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling StatisticsApi->statistics_campaigns_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| How many campaign statistics to return. | [optional] [default to 50]
 **offset** | **int**| How many campaign statistics to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ChannelStatisticsSummaryListApi5Envelope**](ChannelStatisticsSummaryListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statistics_channels_by_name_get**
> ChannelStatisticsSummaryApi5Envelope statistics_channels_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load Channel Statistics

Returns delivery and engagement totals for one named channel. Required Access Level: ViewChannels

### Example
```perl
use Data::Dumper;
use ElasticEmail::StatisticsApi;
my $api_instance = ElasticEmail::StatisticsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the channel to retrieve.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->statistics_channels_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling StatisticsApi->statistics_channels_by_name_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the channel to retrieve. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ChannelStatisticsSummaryApi5Envelope**](ChannelStatisticsSummaryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statistics_channels_get**
> ChannelStatisticsSummaryListApi5Envelope statistics_channels_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Channel Statistics

Returns statistics for the account's active non-campaign channels. Follow the page.next operation when page.has_more is true. Required Access Level: ViewChannels

### Example
```perl
use Data::Dumper;
use ElasticEmail::StatisticsApi;
my $api_instance = ElasticEmail::StatisticsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $limit = 50; # int | How many channel statistics to return.
my $offset = 0; # int | How many channel statistics to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->statistics_channels_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling StatisticsApi->statistics_channels_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| How many channel statistics to return. | [optional] [default to 50]
 **offset** | **int**| How many channel statistics to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ChannelStatisticsSummaryListApi5Envelope**](ChannelStatisticsSummaryListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statistics_get**
> StatisticsSummaryApi5Envelope statistics_get(from => $from, to => $to, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load Account Statistics

Returns aggregate account statistics for whole UTC calendar days from from through to, inclusive. When to is omitted, the range ends on the current UTC day. Required Access Level: ViewReports

### Example
```perl
use Data::Dumper;
use ElasticEmail::StatisticsApi;
my $api_instance = ElasticEmail::StatisticsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $from = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | UTC date and time. Its UTC calendar day is included as the first day in the range.
my $to = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Optional UTC date and time. Its UTC calendar day is included as the last day in the range; it must be later than from.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->statistics_get(from => $from, to => $to, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling StatisticsApi->statistics_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **from** | **DATE_TIME**| UTC date and time. Its UTC calendar day is included as the first day in the range. | 
 **to** | **DATE_TIME**| Optional UTC date and time. Its UTC calendar day is included as the last day in the range; it must be later than from. | [optional] 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**StatisticsSummaryApi5Envelope**](StatisticsSummaryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

