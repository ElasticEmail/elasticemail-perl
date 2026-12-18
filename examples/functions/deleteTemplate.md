# Delete Template

This guide will walk you through steps of deleting existing template from your account using the Perl library. 

*Required Access Level: ModifyTemplates*

## What's a template?
When using Elastic Email you send emails to your contacts. A single template is a body of  email prepared and saved under given name. Till it's deleted it can be reused to send any number of emails.

## Preparation

Download our ElasticEmail-WebApiClient (https://github.com/ElasticEmail/ElasticEmail.WebApiClient.perl) and our library https://github.com/ElasticEmail/elasticemail-perl/tree/master/lib/ElasticEmail.

To install this module, run the following commands:

	perl Makefile.PL
	make
	make test
	make install
    
Create a new Perl file `snippet.pl` and open it in editor of your preference eg. Visual Studio Code (https://code.visualstudio.com/)

## Let's dig into the code

Put the below code to your file.

Load library using below line:

```perl
use ElasticEmail::TemplatesApi;
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level) and get a client instance. The script stops with an error if the variable is not set: 

```perl
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::TemplatesApi->new(
    api_key => {'X-Auth-Token' => $api_key},
);
```

To delete a template you need to specfiy it's name:

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/templates/delete-template

```perl
my $name = 'template name'; # string | Name of template.
```


And finally, call `templates_by_templatename_delete` method from the API to delete a template: 

```perl
$api_instance->templates_by_templatename_delete(template_name => $name);
```


## The whole code to copy and paste:

```perl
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
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
perl functions/deleteTemplate.pl
```