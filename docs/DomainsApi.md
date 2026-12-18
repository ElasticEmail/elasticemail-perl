# ElasticEmail::DomainsApi

## Load the API package
```perl
use ElasticEmail::Object::DomainsApi;
```

All URIs are relative to *https://api.elasticemail.com/v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**domains_by_domain_delete**](DomainsApi.md#domains_by_domain_delete) | **DELETE** /domains/{domain} | Delete Domain
[**domains_by_domain_dkim_post**](DomainsApi.md#domains_by_domain_dkim_post) | **POST** /domains/{domain}/dkim | Generate DKIM Keys
[**domains_by_domain_get**](DomainsApi.md#domains_by_domain_get) | **GET** /domains/{domain} | Load Domain
[**domains_by_domain_put**](DomainsApi.md#domains_by_domain_put) | **PUT** /domains/{domain} | Update Domain
[**domains_by_domain_restricted_get**](DomainsApi.md#domains_by_domain_restricted_get) | **GET** /domains/{domain}/restricted | Check Domain Restriction
[**domains_by_domain_verification_put**](DomainsApi.md#domains_by_domain_verification_put) | **PUT** /domains/{domain}/verification | Verify Domain
[**domains_by_email_default_patch**](DomainsApi.md#domains_by_email_default_patch) | **PATCH** /domains/{email}/default | Set Default Sender
[**domains_get**](DomainsApi.md#domains_get) | **GET** /domains | List Domains
[**domains_post**](DomainsApi.md#domains_post) | **POST** /domains | Add Domain


# **domains_by_domain_delete**
> DomainDetailsApi5Envelope domains_by_domain_delete(domain => $domain, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Delete Domain

Removes the domain from the account, along with any tracking certificate it holds. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain = "domain_example"; # string | Domain name, e.g. example.com
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_domain_delete(domain => $domain, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_domain_delete: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string**| Domain name, e.g. example.com | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_by_domain_dkim_post**
> DomainDkimRecordApi5Envelope domains_by_domain_dkim_post(domain => $domain, selector => $selector, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Generate DKIM Keys

Generates a DKIM key pair for the domain and returns the record to publish. A domain added without one needs this before it can be DKIM signed. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain = "domain_example"; # string | Domain name, e.g. example.com
my $selector = 'api'; # string | DKIM selector the record is published under. Defaults to \"api\".
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_domain_dkim_post(domain => $domain, selector => $selector, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_domain_dkim_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string**| Domain name, e.g. example.com | 
 **selector** | **string**| DKIM selector the record is published under. Defaults to \&quot;api\&quot;. | [optional] [default to &#39;api&#39;]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDkimRecordApi5Envelope**](DomainDkimRecordApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_by_domain_get**
> DomainDetailsApi5Envelope domains_by_domain_get(domain => $domain, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load Domain

Returns a domain configured for the account, including which DNS records still need fixing. Required Access Level: ViewSettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain = "domain_example"; # string | Domain name, e.g. example.com
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_domain_get(domain => $domain, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_domain_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string**| Domain name, e.g. example.com | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_by_domain_put**
> DomainDetailsApi5Envelope domains_by_domain_put(domain => $domain, domain_to_update => $domain_to_update, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Update Domain

Updates the domain's bounce handling and tracking certificate. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain = "domain_example"; # string | Domain name, e.g. example.com
my $domain_to_update = ElasticEmail::Object::DomainToUpdate->new(); # DomainToUpdate | Values to apply
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_domain_put(domain => $domain, domain_to_update => $domain_to_update, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_domain_put: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string**| Domain name, e.g. example.com | 
 **domain_to_update** | [**DomainToUpdate**](DomainToUpdate.md)| Values to apply | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_by_domain_restricted_get**
> DomainRestrictionApi5Envelope domains_by_domain_restricted_get(domain => $domain, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Check Domain Restriction

Says whether a domain may be used as a sending domain at all, before trying to add it. Free providers such as gmail.com are restricted. Required Access Level: ViewSettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain = "domain_example"; # string | Domain name, e.g. example.com
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_domain_restricted_get(domain => $domain, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_domain_restricted_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string**| Domain name, e.g. example.com | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainRestrictionApi5Envelope**](DomainRestrictionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_by_domain_verification_put**
> DomainDetailsApi5Envelope domains_by_domain_verification_put(domain => $domain, tracking_type => $tracking_type, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Verify Domain

Re-checks the domain's DNS records and returns what is still missing. Call it after publishing the records; verification is not automatic. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain = "domain_example"; # string | Domain name, e.g. example.com
my $tracking_type = new ElasticEmail.DomainTrackingType(); # DomainTrackingType | Tracking set-up to verify against
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_domain_verification_put(domain => $domain, tracking_type => $tracking_type, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_domain_verification_put: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string**| Domain name, e.g. example.com | 
 **tracking_type** | [**DomainTrackingType**](.md)| Tracking set-up to verify against | [optional] 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_by_email_default_patch**
> DomainDetailsApi5Envelope domains_by_email_default_patch(email => $email, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Set Default Sender

Makes this address the account's default sender. Its domain must already be verified on the account. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $email = "email_example"; # string | Address to send from by default, e.g. mail@example.com
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_by_email_default_patch(email => $email, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_by_email_default_patch: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **email** | **string**| Address to send from by default, e.g. mail@example.com | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_get**
> DomainDetailsListApi5Envelope domains_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Domains

Returns every domain configured for the account, each with the state of its DNS records. Required Access Level: ViewSettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $limit = 50; # int | How many domains to return.
my $offset = 0; # int | How many domains to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| How many domains to return. | [optional] [default to 50]
 **offset** | **int**| How many domains to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsListApi5Envelope**](DomainDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **domains_post**
> DomainDetailsApi5Envelope domains_post(domain_to_add => $domain_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Add Domain

Adds a sending domain to the account. The domain cannot send until its DNS records are published and verified, which the response's blockers and next steps describe. Required Access Level: ModifySettings

### Example
```perl
use Data::Dumper;
use ElasticEmail::DomainsApi;
my $api_instance = ElasticEmail::DomainsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $domain_to_add = ElasticEmail::Object::DomainToAdd->new(); # DomainToAdd | Domain to add
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->domains_post(domain_to_add => $domain_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling DomainsApi->domains_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain_to_add** | [**DomainToAdd**](DomainToAdd.md)| Domain to add | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

