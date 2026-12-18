# ElasticEmail::InboundRoutesApi

## Load the API package
```perl
use ElasticEmail::Object::InboundRoutesApi;
```

All URIs are relative to *https://api.elasticemail.com/v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**inboundroutes_by_routeid_delete**](InboundRoutesApi.md#inboundroutes_by_routeid_delete) | **DELETE** /inbound-routes/{routeId} | Delete Inbound Route
[**inboundroutes_by_routeid_get**](InboundRoutesApi.md#inboundroutes_by_routeid_get) | **GET** /inbound-routes/{routeId} | Load Inbound Route
[**inboundroutes_by_routeid_patch**](InboundRoutesApi.md#inboundroutes_by_routeid_patch) | **PATCH** /inbound-routes/{routeId} | Update Inbound Route
[**inboundroutes_get**](InboundRoutesApi.md#inboundroutes_get) | **GET** /inbound-routes | List Inbound Routes
[**inboundroutes_order_put**](InboundRoutesApi.md#inboundroutes_order_put) | **PUT** /inbound-routes/order | Change Inbound Route Order
[**inboundroutes_post**](InboundRoutesApi.md#inboundroutes_post) | **POST** /inbound-routes | Add Inbound Route


# **inboundroutes_by_routeid_delete**
> Api5Envelope inboundroutes_by_routeid_delete(route_id => $route_id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Delete Inbound Route

Deletes an inbound route. When it was the last EmailAddress route for its domain, Elastic Email stops receiving that domain's mail for the account; the domain's MX record is not changed. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::InboundRoutesApi;
my $api_instance = ElasticEmail::InboundRoutesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $route_id = "route_id_example"; # string | Identifier of the route (a UUID), as returned when it was added.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->inboundroutes_by_routeid_delete(route_id => $route_id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling InboundRoutesApi->inboundroutes_by_routeid_delete: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **route_id** | **string**| Identifier of the route (a UUID), as returned when it was added. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **inboundroutes_by_routeid_get**
> InboundRouteDetailsApi5Envelope inboundroutes_by_routeid_get(route_id => $route_id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load Inbound Route

Returns an inbound route, and whether anything stops it from receiving mail: its domain's MX record not leading to Elastic Email, no domain receiving mail for a subject route, or an earlier Stop route matching everything it does. The MX record is looked up on every call, so load the route again to see whether a published record took effect. Required Access Level: ViewSettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::InboundRoutesApi;
my $api_instance = ElasticEmail::InboundRoutesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $route_id = "route_id_example"; # string | Identifier of the route (a UUID), as returned when it was added.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->inboundroutes_by_routeid_get(route_id => $route_id, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling InboundRoutesApi->inboundroutes_by_routeid_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **route_id** | **string**| Identifier of the route (a UUID), as returned when it was added. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **inboundroutes_by_routeid_patch**
> InboundRouteDetailsApi5Envelope inboundroutes_by_routeid_patch(route_id => $route_id, inbound_route_changes => $inbound_route_changes, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Update Inbound Route

Changes an inbound route. Only the fields in the body change: a field left out, or sent as null, keeps its current value. The changed route is then checked as a whole, as when it is added, so changing the filter type may need a new filter, and changing the action to ForwardToEmail a new destination. Its position does not change; use Change Inbound Route Order for that. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::InboundRoutesApi;
my $api_instance = ElasticEmail::InboundRoutesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $route_id = "route_id_example"; # string | Identifier of the route (a UUID), as returned when it was added.
my $inbound_route_changes = ElasticEmail::Object::InboundRouteChanges->new(); # InboundRouteChanges | Values to change
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->inboundroutes_by_routeid_patch(route_id => $route_id, inbound_route_changes => $inbound_route_changes, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling InboundRoutesApi->inboundroutes_by_routeid_patch: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **route_id** | **string**| Identifier of the route (a UUID), as returned when it was added. | 
 **inbound_route_changes** | [**InboundRouteChanges**](InboundRouteChanges.md)| Values to change | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **inboundroutes_get**
> InboundRouteDetailsListApi5Envelope inboundroutes_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Inbound Routes

Returns the account's inbound routes in the order they run. For each email, every route whose filter matches runs, first to last, until a matching Stop route ends the run; so a Stop route placed first keeps the routes after it from ever seeing what it matches. Whether anything stops a route from receiving mail is answered for one route at a time. Required Access Level: ViewSettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::InboundRoutesApi;
my $api_instance = ElasticEmail::InboundRoutesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $limit = 50; # int | How many routes to return.
my $offset = 0; # int | How many routes to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->inboundroutes_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling InboundRoutesApi->inboundroutes_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| How many routes to return. | [optional] [default to 50]
 **offset** | **int**| How many routes to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**InboundRouteDetailsListApi5Envelope**](InboundRouteDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **inboundroutes_order_put**
> InboundRouteDetailsListApi5Envelope inboundroutes_order_put(inbound_route_order => $inbound_route_order, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Change Inbound Route Order

Sets the order the account's inbound routes run in, and returns them in that order. Send the ids of all the routes, each once, first to run first. For each email, every route whose filter matches runs in this order until a matching Stop route ends the run, so put a Stop route after the routes that should still see what it matches. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::InboundRoutesApi;
my $api_instance = ElasticEmail::InboundRoutesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $inbound_route_order = ElasticEmail::Object::InboundRouteOrder->new(); # InboundRouteOrder | The new order
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->inboundroutes_order_put(inbound_route_order => $inbound_route_order, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling InboundRoutesApi->inboundroutes_order_put: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inbound_route_order** | [**InboundRouteOrder**](InboundRouteOrder.md)| The new order | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**InboundRouteDetailsListApi5Envelope**](InboundRouteDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **inboundroutes_post**
> InboundRouteDetailsApi5Envelope inboundroutes_post(inbound_route_to_add => $inbound_route_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Add Inbound Route

Adds an inbound route, which runs after the account's existing routes. An EmailAddress route's domain must be one of the account's domains, and starts receiving mail once its MX record leads to Elastic Email; the response says when it does not yet, with the record to publish, and how to send a test email through the route. An account has at most 25 routes, with unique names. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::InboundRoutesApi;
my $api_instance = ElasticEmail::InboundRoutesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $inbound_route_to_add = ElasticEmail::Object::InboundRouteToAdd->new(); # InboundRouteToAdd | Route to add
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->inboundroutes_post(inbound_route_to_add => $inbound_route_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling InboundRoutesApi->inboundroutes_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inbound_route_to_add** | [**InboundRouteToAdd**](InboundRouteToAdd.md)| Route to add | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

