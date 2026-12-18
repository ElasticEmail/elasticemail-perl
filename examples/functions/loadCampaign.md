# Load Campaign

This guide will walk you through the process of loading details of one campaign, by its name, using the Perl library. To list all campaigns, see [loadCampaigns](loadCampaigns.md).

*Required Access Level: ViewCampaigns*

## What's a campaign?
When using Elastic Email, when you send an email to any group of contacts we call that a "campaign".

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
use ElasticEmail::CampaignsApi;
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level) and get a client instance. The script stops with an error if the variable is not set:

```perl
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::CampaignsApi->new(
    api_key => {'X-Auth-Token' => $api_key},
);
```

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/campaigns/load-campaign

The only thing you need to specify is a campaign name:

```perl
my $name = 'hello campaign'; # string | Name of Campaign to get
```

And finally, call `campaigns_by_campaignname_get` method from the API to get the campaign:

```perl
my $result = $api_instance->campaigns_by_campaignname_get(campaign_name => $name);
```

## The whole code to copy and paste:
```perl
use Data::Dumper;
use ElasticEmail::CampaignsApi;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::CampaignsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = 'hello campaign'; # string | Name of Campaign to get

eval {
    my $result = $api_instance->campaigns_by_campaignname_get(campaign_name => $name);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling CampaignsApi->campaigns_by_campaignname_get: $@\n";
}
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
perl functions/loadCampaign.pl
```
