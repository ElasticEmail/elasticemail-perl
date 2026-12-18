use Data::Dumper;
use ElasticEmail::TemplatesApi;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::TemplatesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = 'template name'; # string | Name of template.

eval {
    $api_instance->templates_by_templatename_delete(template_name => $name);
    print Dumper('Template deleted');
};
if ($@) {
    warn "Exception when calling TemplatesApi->templates_by_templatename_delete: $@\n";
}