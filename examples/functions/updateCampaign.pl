use Data::Dumper;
use ElasticEmail::CampaignsApi;
use ElasticEmail::Object::CampaignToSave;
use ElasticEmail::Object::CampaignRecipients;

use ElasticEmail::Object::CampaignContent;
use ElasticEmail::Object::CampaignOptions;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::CampaignsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $name = "campaign name"; # string | Name of Campaign to update
my $campaign = ElasticEmail::Object::CampaignToSave->new(); # CampaignToSave | JSON representation of a campaign
$campaign->status('Draft');

my $recipient = ElasticEmail::Object::CampaignRecipients->new();
my @array = ("recipient list name 1", "recipient list name 2");
$recipient->list_names(\@array);

$campaign->recipients($recipient);

my $options = ElasticEmail::Object::CampaignOptions->new();

my $template = ElasticEmail::Object::CampaignContent->new();

$template->template_name('template name');
$template->reply_to('test@domain.com');
$template->from('test@domain.com');
$template->subject('subject');

$campaign->options($options);
$campaign->content([$template]);

eval {
    my $result = $api_instance->campaigns_by_campaignname_put(campaign_name => $name, campaign_to_save => $campaign);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling CampaignsApi->campaigns_by_campaignname_put: $@\n";
}