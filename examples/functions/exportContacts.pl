use Data::Dumper;
use ElasticEmail::ContactsApi;
use ElasticEmail::Object::ContactSelectionByRule;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $file_format = 'Csv'; # ContactExportFileFormat | Format of the exported file
my $rule = ElasticEmail::Object::ContactSelectionByRule->new(); # ContactSelectionByRule | The rule that selects the contacts
$rule->rule('Status = Engaged');
my $compression_format = 'None'; # ContactExportCompressionFormat | File compression format. None or Zip.
my $file_name = 'Engaged Contacts.txt'; # string | Name of your file including extension.

eval {
    my $result = $api_instance->contacts_export_by_rule_post(contact_selection_by_rule => $rule, file_format => $file_format, compression_format => $compression_format, file_name => $file_name);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling ContactsApi->contacts_export_by_rule_post: $@\n";
}