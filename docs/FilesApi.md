# ElasticEmail::FilesApi

## Load the API package
```perl
use ElasticEmail::Object::FilesApi;
```

All URIs are relative to *https://api.elasticemail.com/v5*

Method | HTTP request | Description
------------- | ------------- | -------------
[**files_by_name_delete**](FilesApi.md#files_by_name_delete) | **DELETE** /files/{name} | Delete File
[**files_by_name_get**](FilesApi.md#files_by_name_get) | **GET** /files/{name} | Download File
[**files_by_name_info_get**](FilesApi.md#files_by_name_info_get) | **GET** /files/{name}/info | Load File Details
[**files_get**](FilesApi.md#files_get) | **GET** /files | List Files
[**files_post**](FilesApi.md#files_post) | **POST** /files | Upload File


# **files_by_name_delete**
> Api5Envelope files_by_name_delete(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Delete File

Permanently deletes all of the account's files with the given name, including any historical duplicates. Required Access Level: ModifyFiles

### Example
```perl
use Data::Dumper;
use ElasticEmail::FilesApi;
my $api_instance = ElasticEmail::FilesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the files to delete. Every file with this name on the account is removed.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->files_by_name_delete(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling FilesApi->files_by_name_delete: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the files to delete. Every file with this name on the account is removed. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **files_by_name_get**
> string files_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Download File

Downloads the file bytes. Errors are returned as problem responses instead of file content. Required Access Level: ViewFiles

### Example
```perl
use Data::Dumper;
use ElasticEmail::FilesApi;
my $api_instance = ElasticEmail::FilesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the file to download.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->files_by_name_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling FilesApi->files_by_name_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the file to download. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

**string**

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/*, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **files_by_name_info_get**
> StoredFileApi5Envelope files_by_name_info_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Load File Details

Returns metadata for a file owned by the account. Required Access Level: ViewFiles

### Example
```perl
use Data::Dumper;
use ElasticEmail::FilesApi;
my $api_instance = ElasticEmail::FilesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "name_example"; # string | Name of the file.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->files_by_name_info_get(name => $name, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling FilesApi->files_by_name_info_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **string**| Name of the file. | 
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**StoredFileApi5Envelope**](StoredFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **files_get**
> StoredFileListApi5Envelope files_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

List Files

Returns a page of files owned by the account, ordered by creation ID ascending. Required Access Level: ViewFiles

### Example
```perl
use Data::Dumper;
use ElasticEmail::FilesApi;
my $api_instance = ElasticEmail::FilesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $limit = 50; # int | Maximum number of files to return.
my $offset = 0; # int | Number of files to skip.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->files_get(limit => $limit, offset => $offset, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling FilesApi->files_get: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| Maximum number of files to return. | [optional] [default to 50]
 **offset** | **int**| Number of files to skip. | [optional] [default to 0]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**StoredFileListApi5Envelope**](StoredFileListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **files_post**
> StoredFileApi5Envelope files_post(body => $body, content_disposition => $content_disposition, expires_after_days => $expires_after_days, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as)

Upload File

Uploads one file sent as the raw request body, with its name in Content-Disposition. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyFiles

### Example
```perl
use Data::Dumper;
use ElasticEmail::FilesApi;
my $api_instance = ElasticEmail::FilesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => 'YOUR_API_KEY'},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $body = ElasticEmail::Object::string->new(); # string | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File sent as the whole body, with its name in Content-Disposition.
my $content_disposition = "content_disposition_example"; # string | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
my $expires_after_days = 35; # int | Days to retain the file; defaults to 35. A value of zero or less means no expiry.
my $x_elastic_email_impersonate_as = "x_elastic_email_impersonate_as_example"; # string | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.

eval {
    my $result = $api_instance->files_post(body => $body, content_disposition => $content_disposition, expires_after_days => $expires_after_days, x_elastic_email_impersonate_as => $x_elastic_email_impersonate_as);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling FilesApi->files_post: $@\n";
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **string****string**| Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File sent as the whole body, with its name in Content-Disposition. | 
 **content_disposition** | **string**| The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] 
 **expires_after_days** | **int**| Days to retain the file; defaults to 35. A value of zero or less means no expiry. | [optional] [default to 35]
 **x_elastic_email_impersonate_as** | **string**| Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] 

### Return type

[**StoredFileApi5Envelope**](StoredFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

 - **Content-Type**: application/octet-stream
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

