use Data::Dumper;
use ElasticEmail::Object::ListToAdd;
use ElasticEmail::ListsApi;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ListsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $list_to_add = ElasticEmail::Object::ListToAdd->new(); # ListToAdd | 
$list_to_add->name('List Name');
eval {
    my $result = $api_instance->lists_post(list_to_add => $list_to_add);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling ListsApi->lists_post: $@\n";
}