use Data::Dumper;
use ElasticEmail::TemplatesApi;
use ElasticEmail::Object::TemplateToSave;
use ElasticEmail::Object::TemplateBodyPart;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::TemplatesApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $template_to_save = ElasticEmail::Object::TemplateToSave->new(); # TemplateToSave | 
$template_to_save->name('template name');
$template_to_save->subject('template subject');

my $body = ElasticEmail::Object::TemplateBodyPart->new();
$body->content_type('HTML');
$body->content('<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
        <html xmlns="http://www.w3.org/1999/xhtml" lang="EN">
          <head>
            <style type="text/css">
                .mydiv {
                    background: #FFBD5A;
                    text-align: center;
                    padding: 40px;
                }
            </style>
            <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
          </head>
        <body>
        <div class="mydiv">
            <h1>My template</h1>
        </div>
        </body>
        </html>');

$template_to_save->template_scope('Global');
$template_to_save->body([$body]);

eval {
    my $result = $api_instance->templates_post(template_to_save => $template_to_save);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling TemplatesApi->templates_post: $@\n";
}