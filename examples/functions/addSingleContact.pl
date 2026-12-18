use Data::Dumper;
use JSON;
use ElasticEmail::ContactsApi;
use ElasticEmail::Object::ContactToAdd;
use ElasticEmail::Object::ContactsToAdd;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $contact_to_add = ElasticEmail::Object::ContactToAdd->new(); # ARRAY[ContactToAdd] | 
$contact_to_add->email('test@domain.com');
$contact_to_add->first_name('test');
$contact_to_add->last_name('test');
$contact_to_add->status('Active');

my @contact_to_add_array = ();
push(@contact_to_add_array, $contact_to_add);

my $listnames = ["perlList"]; # ARRAY[string] | Names of lists to which the uploaded contacts should be added to

my $contacts_to_add = ElasticEmail::Object::ContactsToAdd->new(); # ContactsToAdd | The contacts, and the lists to add them to
$contacts_to_add->contacts(\@contact_to_add_array);
$contacts_to_add->list_names($listnames);

eval {
    my $result = $api_instance->contacts_post(contacts_to_add => $contacts_to_add);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling ContactsApi->contacts_post: $@\n";
}