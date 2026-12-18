# ElasticEmail::EventsApi

## Load the API package
```perl
use ElasticEmail::Object::EventsApi;
```

All URIs are relative to *https://api.elasticemail.com/v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**events_by_transactionid_get**](EventsApi.md#events_by_transactionid_get) | **GET** /events/{transactionId} | List Transaction Events
[**events_channels_by_name_export_post**](EventsApi.md#events_channels_by_name_export_post) | **POST** /events/channels/{name}/export | Export Channel Events
[**events_channels_by_name_get**](EventsApi.md#events_channels_by_name_get) | **GET** /events/channels/{name} | List Channel Events
[**events_channels_export_by_id_status_get**](EventsApi.md#events_channels_export_by_id_status_get) | **GET** /events/channels/export/{id}/status | Get Channel Event Export Status
[**events_export_by_id_status_get**](EventsApi.md#events_export_by_id_status_get) | **GET** /events/export/{id}/status | Get Event Export Status
[**events_export_post**](EventsApi.md#events_export_post) | **POST** /events/export | Export Events
[**events_get**](EventsApi.md#events_get) | **GET** /events | List Events
[**events_messages_by_msgid_get**](EventsApi.md#events_messages_by_msgid_get) | **GET** /events/messages/{msgid} | Load Message Event History


# **events_by_transactionid_get**
> EventDetailsListApi5Envelope events_by_transactionid_get(transaction_id => $transaction_id, from => $from, to => $to, order_by => $order_by, limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Transaction Events

Returns a page of delivery and engagement events for one transaction. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $transaction_id = "transaction_id_example"; # string | Transaction identifier returned when the email was sent.
my $from = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
my $to = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
my $order_by = new ElasticEmail.EventOrderBy(); # EventOrderBy | Ordering for event timestamps.
my $limit = 50; # int | How many events to return.
my $offset = 0; # int | How many matching events to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_by_transactionid_get(transaction_id => $transaction_id, from => $from, to => $to, order_by => $order_by, limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_by_transactionid_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **transaction_id** | **string**| Transaction identifier returned when the email was sent. | 
 **from** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] 
 **to** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] 
 **order_by** | [**EventOrderBy**](.md)| Ordering for event timestamps. | [optional] 
 **limit** | **int**| How many events to return. | [optional] [default to 50]
 **offset** | **int**| How many matching events to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_channels_by_name_export_post**
> EventExportApi5Envelope events_channels_by_name_export_post(name => $name, event_types => $event_types, from => $from, to => $to, file_format => $file_format, compression_format => $compression_format, file_name => $file_name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Export Channel Events

Starts an asynchronous export of delivery and engagement events for one channel. Poll the returned status operation until the export is Ready. Required Access Level: Export

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the channel whose events are exported.
my $event_types = [(new ElasticEmail.EventType())]; # ARRAY[EventType] | Event types to include. Omit to include every public event type.
my $from = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
my $to = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
my $file_format = new ElasticEmail.EventExportFileFormat(); # EventExportFileFormat | Format of the generated export file.
my $compression_format = new ElasticEmail.EventExportCompressionFormat(); # EventExportCompressionFormat | Compression applied to the generated export file.
my $file_name = "file_name_example"; # string | Optional name for the generated export file.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_channels_by_name_export_post(name => $name, event_types => $event_types, from => $from, to => $to, file_format => $file_format, compression_format => $compression_format, file_name => $file_name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_channels_by_name_export_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the channel whose events are exported. | 
 **event_types** | [**ARRAY[EventType]**](EventType.md)| Event types to include. Omit to include every public event type. | [optional] 
 **from** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] 
 **to** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] 
 **file_format** | [**EventExportFileFormat**](.md)| Format of the generated export file. | [optional] 
 **compression_format** | [**EventExportCompressionFormat**](.md)| Compression applied to the generated export file. | [optional] 
 **file_name** | **string**| Optional name for the generated export file. | [optional] 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventExportApi5Envelope**](EventExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_channels_by_name_get**
> EventDetailsListApi5Envelope events_channels_by_name_get(name => $name, event_types => $event_types, from => $from, to => $to, order_by => $order_by, limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Channel Events

Returns a page of delivery and engagement events for one channel. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the channel whose events are returned.
my $event_types = [(new ElasticEmail.EventType())]; # ARRAY[EventType] | Event types to include. Omit to include every public event type.
my $from = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
my $to = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
my $order_by = new ElasticEmail.EventOrderBy(); # EventOrderBy | Ordering for event timestamps.
my $limit = 50; # int | How many events to return.
my $offset = 0; # int | How many matching events to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_channels_by_name_get(name => $name, event_types => $event_types, from => $from, to => $to, order_by => $order_by, limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_channels_by_name_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the channel whose events are returned. | 
 **event_types** | [**ARRAY[EventType]**](EventType.md)| Event types to include. Omit to include every public event type. | [optional] 
 **from** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] 
 **to** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] 
 **order_by** | [**EventOrderBy**](.md)| Ordering for event timestamps. | [optional] 
 **limit** | **int**| How many events to return. | [optional] [default to 50]
 **offset** | **int**| How many matching events to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_channels_export_by_id_status_get**
> EventExportStatusApi5Envelope events_channels_export_by_id_status_get(id => $id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Get Channel Event Export Status

Returns the current status of a channel event export. Required Access Level: Export

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $id = "id_example"; # string | Export identifier returned when the export was started.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_channels_export_by_id_status_get(id => $id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_channels_export_by_id_status_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **string**| Export identifier returned when the export was started. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventExportStatusApi5Envelope**](EventExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_export_by_id_status_get**
> EventExportStatusApi5Envelope events_export_by_id_status_get(id => $id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Get Event Export Status

Returns the current status of an account event export. Required Access Level: Export

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $id = "id_example"; # string | Export identifier returned when the export was started.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_export_by_id_status_get(id => $id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_export_by_id_status_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **string**| Export identifier returned when the export was started. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventExportStatusApi5Envelope**](EventExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_export_post**
> EventExportApi5Envelope events_export_post(event_types => $event_types, from => $from, to => $to, file_format => $file_format, compression_format => $compression_format, file_name => $file_name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Export Events

Starts an asynchronous export of account delivery and engagement events. Poll the returned status operation until the export is Ready. Required Access Level: Export

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $event_types = [(new ElasticEmail.EventType())]; # ARRAY[EventType] | Event types to include. Omit to include every public event type.
my $from = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
my $to = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
my $file_format = new ElasticEmail.EventExportFileFormat(); # EventExportFileFormat | Format of the generated export file.
my $compression_format = new ElasticEmail.EventExportCompressionFormat(); # EventExportCompressionFormat | Compression applied to the generated export file.
my $file_name = "file_name_example"; # string | Optional name for the generated export file.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_export_post(event_types => $event_types, from => $from, to => $to, file_format => $file_format, compression_format => $compression_format, file_name => $file_name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_export_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **event_types** | [**ARRAY[EventType]**](EventType.md)| Event types to include. Omit to include every public event type. | [optional] 
 **from** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] 
 **to** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] 
 **file_format** | [**EventExportFileFormat**](.md)| Format of the generated export file. | [optional] 
 **compression_format** | [**EventExportCompressionFormat**](.md)| Compression applied to the generated export file. | [optional] 
 **file_name** | **string**| Optional name for the generated export file. | [optional] 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventExportApi5Envelope**](EventExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_get**
> EventDetailsListApi5Envelope events_get(event_types => $event_types, from => $from, to => $to, order_by => $order_by, limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Events

Returns a page of delivery and engagement events for the account. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $event_types = [(new ElasticEmail.EventType())]; # ARRAY[EventType] | Event types to include. Omit to include every public event type.
my $from = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
my $to = DateTime->from_epoch(epoch => str2time('null')); # DATE_TIME | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
my $order_by = new ElasticEmail.EventOrderBy(); # EventOrderBy | Ordering for event timestamps.
my $limit = 50; # int | How many events to return.
my $offset = 0; # int | How many matching events to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_get(event_types => $event_types, from => $from, to => $to, order_by => $order_by, limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **event_types** | [**ARRAY[EventType]**](EventType.md)| Event types to include. Omit to include every public event type. | [optional] 
 **from** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] 
 **to** | **DATE_TIME**| Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] 
 **order_by** | [**EventOrderBy**](.md)| Ordering for event timestamps. | [optional] 
 **limit** | **int**| How many events to return. | [optional] [default to 50]
 **offset** | **int**| How many matching events to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **events_messages_by_msgid_get**
> MessageEventHistoryApi5Envelope events_messages_by_msgid_get(msgid => $msgid, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load Message Event History

Returns the complete retained event history for one message ID. When the retained partition exists but no event has arrived yet, the response is Pending and its poll tells the caller how to wait. A false EventHorizon.HistoryComplete means delivery is still pending or the message's log partition has expired; inspect EventHorizon.Detail to distinguish them. Required Access Level: ViewReports

### Example
```perl
use Data::Dumper;
use ElasticEmail::EventsApi;
my $api_instance = ElasticEmail::EventsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $msgid = "msgid_example"; # string | Message identifier returned when the email was sent.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->events_messages_by_msgid_get(msgid => $msgid, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling EventsApi->events_messages_by_msgid_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **msgid** | **string**| Message identifier returned when the email was sent. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**MessageEventHistoryApi5Envelope**](MessageEventHistoryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

