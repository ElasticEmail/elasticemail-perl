# Add Campaign

This guide will walk you through the process of creating your first campaign using the Perl library. 

*Required Access Level: ModifyCampaigns*

## What's a campaign?
When using Elastic Email, when you send an email to any group of contacts we call that a "campaign".

To send a campaign you need a template (which becomes the email body itself) and you need contacts (the recipients who receive the email).

## Preparation

Download our ElasticEmail-WebApiClient (https://github.com/ElasticEmail/ElasticEmail.WebApiClient.perl) and our library https://github.com/ElasticEmail/elasticemail-perl/tree/master/lib/ElasticEmail.

To install this module, run the following commands:

	perl Makefile.PL
	make
	make test
	make install
    
Create a new Perl file `snippet.pl` and open it in editor of your preference eg. Visual Studio Code (https://code.visualstudio.com/)


### Let's dig into the code

Put the below code to your file.

Load libraries using below line:

```perl
use ElasticEmail::Object::CampaignToSave;
use ElasticEmail::Object::CampaignStatus;
use ElasticEmail::Object::CampaignContent;
use ElasticEmail::Object::CampaignRecipients;
use ElasticEmail::Object::CampaignOptions;
use ElasticEmail::CampaignsApi;
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level) and get a client instance. The script stops with an error if the variable is not set: 

```perl
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::CampaignsApi->new(
    api_key => {'X-Auth-Token' => $api_key},
);
```

Create an example campaign object:
- Name: defines campaign name by which you can identify it later
- Recipients: define your audience
- Conent: define your message details
- Status: define status in which campaign should be created

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/campaigns/add-campaign

```perl
my $name = 'new campaign name';

my $recipient = ElasticEmail::Object::CampaignRecipients->new();
$recipient->segment_names(['segment name']);

my $options = ElasticEmail::Object::CampaignOptions->new();

my $template = ElasticEmail::Object::CampaignContent->new();
$template->template_name('template name');
$template->reply_to('test@domain.com');
$template->from('test@domain.com');
$template->subject('subject');

my $campaign = ElasticEmail::Object::CampaignToSave->new(); # CampaignToSave | JSON representation of a campaign

$campaign->name($name);
$campaign->status('Draft');
$campaign->options($options);
$campaign->recipients($recipient);
$campaign->content([$template]);

```

Create an instance of CampaignsApi that will be used to create a campaign.

```perl
my $result = $api_instance->campaigns_post(campaign_to_save => $campaign);
```

## The whole code to copy and paste:
```perl
use Data::Dumper;
use ElasticEmail::Object::CampaignToSave;
use ElasticEmail::Object::CampaignStatus;
use ElasticEmail::Object::CampaignContent;
use ElasticEmail::Object::CampaignRecipients;
use ElasticEmail::Object::CampaignOptions;
use ElasticEmail::CampaignsApi;

my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::CampaignsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = 'new campaign name';

my $recipient = ElasticEmail::Object::CampaignRecipients->new();
$recipient->segment_names(['segment name']);

my $options = ElasticEmail::Object::CampaignOptions->new();

my $template = ElasticEmail::Object::CampaignContent->new();

$template->template_name('template name');
$template->reply_to('test@domain.com');
$template->from('test@domain.com');
$template->subject('subject');

my $campaign = ElasticEmail::Object::CampaignToSave->new(); # CampaignToSave | JSON representation of a campaign

$campaign->name($name);
$campaign->status('Draft');
$campaign->options($options);
$campaign->recipients($recipient);
$campaign->content([$template]);

eval {
    my $result = $api_instance->campaigns_post(campaign_to_save => $campaign);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling CampaignsApi->campaigns_post: $@\n";
}
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
perl functions/addCampaign.pl
```