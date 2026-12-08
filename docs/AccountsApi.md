# ElasticEmail::AccountsApi

## Load the API package
```perl
use ElasticEmail::Object::AccountsApi;
```

All URIs are relative to *https://api.elasticemail.com/v4*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accounts_get**](AccountsApi.md#accounts_get) | **GET** /accounts | Load Available Accounts


# **accounts_get**
> ARRAY[AccountSummary] accounts_get(limit => $limit, offset => $offset)

Load Available Accounts

Returns the authenticated account and, when permitted, its direct subaccounts. Required Access Level: ViewAccount

### Example
```perl
use Data::Dumper;
use ElasticEmail::AccountsApi;
my $api_instance = ElasticEmail::AccountsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-ElasticEmail-ApiKey' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-ElasticEmail-ApiKey' => 'Bearer'},
);

my $limit = 56; # int | Maximum number of accounts to return. Use 0 to return all accounts. Must not be negative.
my $offset = 56; # int | Number of accounts to skip. Must not be negative.

eval {
    my $result = $api_instance->accounts_get(limit => $limit, offset => $offset);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling AccountsApi->accounts_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| Maximum number of accounts to return. Use 0 to return all accounts. Must not be negative. | [optional] 
 **offset** | **int**| Number of accounts to skip. Must not be negative. | [optional] 

### Return type

[**ARRAY[AccountSummary]**](AccountSummary.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

