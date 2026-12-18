use Data::Dumper;
use ElasticEmail::Object::ContactSelectionByEmails;
use ElasticEmail::ContactsApi;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $contact_selection_by_emails = ElasticEmail::Object::ContactSelectionByEmails->new(); # ContactSelectionByEmails | Provide either rule or a list of emails, not both.
$contact_selection_by_emails->emails(['johnsmith@domain.com', 'johndoe@domain.com']);

eval {
    $api_instance->contacts_delete_post(contact_selection_by_emails => $contact_selection_by_emails);
    print Dumper('Contacts deleted');
};
if ($@) {
    warn "Exception when calling ContactsApi->contacts_delete_post: $@\n";
}
