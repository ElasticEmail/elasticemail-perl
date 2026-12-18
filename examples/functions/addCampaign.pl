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

my $name = 'testnameperl41';

my $recipient = ElasticEmail::Object::CampaignRecipients->new();
$recipient->segment_names(['do mnie']);

my $options = ElasticEmail::Object::CampaignOptions->new();

my $template = ElasticEmail::Object::CampaignContent->new();

$template->template_name('news!%$#$%:2022-03-21 13:02:14:2022-03-22 22:32:13 2022-03-22 10:32:22 PM');
$template->reply_to('myemail@domain.com');
$template->from('myemail@domain.com');
$template->subject('news!%$#$%:2022-03-21 13:02:14:2022-03-22 22:32:13');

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