# Load Statistics

This guide will walk you through steps of loading basic delivery statistics from your account using the Perl library. 

*Required Access Level: ViewReports*

## What statistics are returned?
When using Elastic Email you send emails to your contacts from that we create some statistics reports for you eg. number of emails sent, number of delivered messages, number of bounced messages, number of unsubscribed messages etc.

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
use ElasticEmail::StatisticsApi;
use DateTime;
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level) and get a client instance. The script stops with an error if the variable is not set: 

```perl
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::StatisticsApi->new(
    api_key => {'X-Auth-Token' => $api_key},
);
```

First you need to specify a date range:
- from date
- to date – optional

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/statistics/load-account-statistics

```perl
my $from = DateTime->new(year => 2026, month => 11, day => 1); # DateTime | Starting date for search.
my $to = DateTime->new(year => 2026, month => 11, day => 30); # DateTime | Ending date for search. Optional.
```

And finally, call `statistics_get` method from the API to fetch statistics and print the main counters from the response's `data`: 

```perl
my $result = $api_instance->statistics_get(from => $from, to => $to);
my $stats = $result->data;
print "Statistics from 2026-11-01 to 2026-11-30\n";
print "Recipients: ", $stats->recipients, "\n";
print "Delivered: ", $stats->delivered, "\n";
print "Opened: ", $stats->opened, "\n";
print "Clicked: ", $stats->clicked, "\n";
print "Bounced: ", $stats->bounced, "\n";
print "Unsubscribed: ", $stats->unsubscribed, "\n";
```


## The whole code to copy and paste:
```perl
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
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
perl functions/loadStatistics.pl
```