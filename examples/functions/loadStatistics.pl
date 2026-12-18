use ElasticEmail::StatisticsApi;
use DateTime;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::StatisticsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $from = DateTime->new(year => 2026, month => 11, day => 1); # DateTime | Starting date for search.
my $to = DateTime->new(year => 2026, month => 11, day => 30); # DateTime | Ending date for search. Optional.

eval {
    my $result = $api_instance->statistics_get(from => $from, to => $to);
    my $stats = $result->data;
    print "Statistics from 2026-11-01 to 2026-11-30\n";
    print "Recipients: ", $stats->recipients, "\n";
    print "Delivered: ", $stats->delivered, "\n";
    print "Opened: ", $stats->opened, "\n";
    print "Clicked: ", $stats->clicked, "\n";
    print "Bounced: ", $stats->bounced, "\n";
    print "Unsubscribed: ", $stats->unsubscribed, "\n";
};
if ($@) {
    warn "Exception when calling StatisticsApi->statistics_get: $@\n";
}