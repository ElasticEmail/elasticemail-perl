# ElasticEmail::SecurityApi

## Load the API package
```perl
use ElasticEmail::Object::SecurityApi;
```

All URIs are relative to *https://api.elasticemail.com/v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**security_apikeys_by_name_delete**](SecurityApi.md#security_apikeys_by_name_delete) | **DELETE** /security/apikeys/{name} | Delete API Key
[**security_apikeys_by_name_get**](SecurityApi.md#security_apikeys_by_name_get) | **GET** /security/apikeys/{name} | Load API Key
[**security_apikeys_by_name_patch**](SecurityApi.md#security_apikeys_by_name_patch) | **PATCH** /security/apikeys/{name} | Update API Key
[**security_apikeys_get**](SecurityApi.md#security_apikeys_get) | **GET** /security/apikeys | List API Keys
[**security_apikeys_post**](SecurityApi.md#security_apikeys_post) | **POST** /security/apikeys | Add API Key
[**security_smtp_by_name_delete**](SecurityApi.md#security_smtp_by_name_delete) | **DELETE** /security/smtp/{name} | Delete SMTP Credential
[**security_smtp_by_name_get**](SecurityApi.md#security_smtp_by_name_get) | **GET** /security/smtp/{name} | Load SMTP Credential
[**security_smtp_by_name_patch**](SecurityApi.md#security_smtp_by_name_patch) | **PATCH** /security/smtp/{name} | Update SMTP Credential
[**security_smtp_get**](SecurityApi.md#security_smtp_get) | **GET** /security/smtp | List SMTP Credentials
[**security_smtp_post**](SecurityApi.md#security_smtp_post) | **POST** /security/smtp | Add SMTP Credential


# **security_apikeys_by_name_delete**
> Api5Envelope security_apikeys_by_name_delete(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Delete API Key

Deletes an API key. Calls made with it are refused from then on, including calls already on their way. A key can only delete a key whose access levels it holds itself; it can delete itself. Required Access Level: ModifyAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the API key.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_apikeys_by_name_delete(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_apikeys_by_name_delete: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the API key. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_apikeys_by_name_get**
> ApiKeyDetailsApi5Envelope security_apikeys_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load API Key

Returns an API key, including whether it has expired. Its token is never included. Required Access Level: ViewAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the API key.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_apikeys_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_apikeys_by_name_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the API key. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ApiKeyDetailsApi5Envelope**](ApiKeyDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_apikeys_by_name_patch**
> ApiKeyDetailsApi5Envelope security_apikeys_by_name_patch(name => $name, api_key_changes => $api_key_changes, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Update API Key

Changes an API key. Only the fields in the body change: a field left out, or sent as null, keeps its current value. AccessLevels (or Preset) and AllowedIpRanges replace the current values as a whole. The token stays the same and is not returned. A key can only change a key whose access levels it holds itself, and only grant levels it holds and that are on the account's plan. Required Access Level: ModifyAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the API key.
my $api_key_changes = ElasticEmail::Object::ApiKeyChanges->new(); # ApiKeyChanges | Values to change
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_apikeys_by_name_patch(name => $name, api_key_changes => $api_key_changes, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_apikeys_by_name_patch: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the API key. | 
 **api_key_changes** | [**ApiKeyChanges**](ApiKeyChanges.md)| Values to change | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ApiKeyDetailsApi5Envelope**](ApiKeyDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_apikeys_get**
> ApiKeyDetailsListApi5Envelope security_apikeys_get(x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List API Keys

Returns every API key of the account. Tokens are never included. Required Access Level: ViewAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_apikeys_get(x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_apikeys_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**ApiKeyDetailsListApi5Envelope**](ApiKeyDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_apikeys_post**
> NewApiKeyApi5Envelope security_apikeys_post(api_key_to_add => $api_key_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Add API Key

Creates an API key and returns its token. The token is returned in this response only and can never be read again, by any operation: store it before doing anything else. If it is lost, delete the key and create a new one. Grant either a list of AccessLevels or a Preset. A key can only grant access levels it holds itself, and only those on the account's plan. To create a key for a sub-account, send the sub-account's email in the X-ElasticEmail-ImpersonateAs header. Required Access Level: ModifyAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $api_key_to_add = ElasticEmail::Object::ApiKeyToAdd->new(); # ApiKeyToAdd | API key to create
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_apikeys_post(api_key_to_add => $api_key_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_apikeys_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **api_key_to_add** | [**ApiKeyToAdd**](ApiKeyToAdd.md)| API key to create | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**NewApiKeyApi5Envelope**](NewApiKeyApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_smtp_by_name_delete**
> Api5Envelope security_smtp_by_name_delete(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Delete SMTP Credential

Deletes an SMTP credential. SMTP logins with it are refused from then on. The key making this call must itself be able to send (SendHttp). Required Access Level: ModifyAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | The SMTP username of the credential.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_smtp_by_name_delete(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_smtp_by_name_delete: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| The SMTP username of the credential. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_smtp_by_name_get**
> SmtpCredentialDetailsApi5Envelope security_smtp_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load SMTP Credential

Returns an SMTP credential, including whether it has expired. Its password is never included. Required Access Level: ViewAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | The SMTP username of the credential.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_smtp_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_smtp_by_name_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| The SMTP username of the credential. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**SmtpCredentialDetailsApi5Envelope**](SmtpCredentialDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_smtp_by_name_patch**
> SmtpCredentialDetailsApi5Envelope security_smtp_by_name_patch(name => $name, smtp_credential_changes => $smtp_credential_changes, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Update SMTP Credential

Changes an SMTP credential. Only the fields in the body change: a field left out, or sent as null, keeps its current value. AllowedIpRanges replaces the current ranges as a whole. The password stays the same and is not returned. The key making this call must itself be able to send (SendHttp). Required Access Level: ModifyAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | The SMTP username of the credential.
my $smtp_credential_changes = ElasticEmail::Object::SmtpCredentialChanges->new(); # SmtpCredentialChanges | Values to change
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_smtp_by_name_patch(name => $name, smtp_credential_changes => $smtp_credential_changes, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_smtp_by_name_patch: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| The SMTP username of the credential. | 
 **smtp_credential_changes** | [**SmtpCredentialChanges**](SmtpCredentialChanges.md)| Values to change | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**SmtpCredentialDetailsApi5Envelope**](SmtpCredentialDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_smtp_get**
> SmtpCredentialDetailsListApi5Envelope security_smtp_get(x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List SMTP Credentials

Returns every SMTP credential of the account. Passwords are never included. Required Access Level: ViewAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_smtp_get(x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_smtp_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**SmtpCredentialDetailsListApi5Envelope**](SmtpCredentialDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **security_smtp_post**
> NewSmtpCredentialApi5Envelope security_smtp_post(smtp_credential_to_add => $smtp_credential_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Add SMTP Credential

Creates an SMTP credential and returns its password. The password is returned in this response only and can never be read again, by any operation: store it before doing anything else. If it is lost, delete the credential and create a new one. The credential can only send email over SMTP, using Name as the username; the key making this call must itself be able to send (SendHttp). To create a credential for a sub-account, send the sub-account's email in the X-ElasticEmail-ImpersonateAs header. Required Access Level: ModifyAccessTokens

### Example
```perl
use Data::Dumper;
use ElasticEmail::SecurityApi;
my $api_instance = ElasticEmail::SecurityApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $smtp_credential_to_add = ElasticEmail::Object::SmtpCredentialToAdd->new(); # SmtpCredentialToAdd | SMTP credential to create
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->security_smtp_post(smtp_credential_to_add => $smtp_credential_to_add, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling SecurityApi->security_smtp_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **smtp_credential_to_add** | [**SmtpCredentialToAdd**](SmtpCredentialToAdd.md)| SMTP credential to create | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**NewSmtpCredentialApi5Envelope**](NewSmtpCredentialApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

