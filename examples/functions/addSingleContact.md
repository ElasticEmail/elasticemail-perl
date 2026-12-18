# Add Contacts

This guide will walk you through the process of adding new contacts to your account using the Perl library. 

*Required Access Level: ModifyContacts*

## What's contact?
When using Elastic Email, you send emails to contacts – recipients who receive your emails. Contacts can be grouped by created segments or lists.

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
use ElasticEmail::ContactsApi;
use ElasticEmail::Object::ContactToAdd;
use ElasticEmail::Object::ContactsToAdd;
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level) and get a client instance. The script stops with an error if the variable is not set: 

```perl
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(
    api_key => {'X-Auth-Token' => $api_key},
);
```

Create an array with new contacts.

You can pass an array with up to 1000 contacts.

The `Email` field is mandatory, the rest is optional.

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/contacts/add-contacts

```perl
my $contact_to_add = ElasticEmail::Object::ContactToAdd->new(); # ARRAY[ContactToAdd]
$contact_to_add->email('test@domain.com');
$contact_to_add->first_name('test');
$contact_to_add->last_name('test');
$contact_to_add->status('Active');

my @contact_to_add_array = ();
push(@contact_to_add_array, $contact_to_add);
```

Specify an existing list name, otherwise contacts will be added to all contacts. Put the contacts and the list names together in one `ContactsToAdd` object:

```perl
my $listnames = ["perlList"]; # ARRAY[string] | Names of lists to which the uploaded contacts should be added to

my $contacts_to_add = ElasticEmail::Object::ContactsToAdd->new(); # ContactsToAdd | The contacts, and the lists to add them to
$contacts_to_add->contacts(\@contact_to_add_array);
$contacts_to_add->list_names($listnames);
```

And finally, call `contacts_post` method from the API to add contacts: 

```perl
my $result = $api_instance->contacts_post(contacts_to_add => $contacts_to_add);
```

## The whole code to copy and paste:

```perl
use Data::Dumper;
use JSON;
use ElasticEmail::ContactsApi;
use ElasticEmail::Object::ContactToAdd;
use ElasticEmail::Object::ContactsToAdd;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $contact_to_add = ElasticEmail::Object::ContactToAdd->new(); # ARRAY[ContactToAdd] | 
$contact_to_add->email('test@domain.com');
$contact_to_add->first_name('test');
$contact_to_add->last_name('test');
$contact_to_add->status('Active');


my @contact_to_add_array = ();
push(@contact_to_add_array, $contact_to_add);

my $listnames = ["perlList"]; # ARRAY[string] | Names of lists to which the uploaded contacts should be added to

my $contacts_to_add = ElasticEmail::Object::ContactsToAdd->new(); # ContactsToAdd | The contacts, and the lists to add them to
$contacts_to_add->contacts(\@contact_to_add_array);
$contacts_to_add->list_names($listnames);

eval {
    my $result = $api_instance->contacts_post(contacts_to_add => $contacts_to_add);
    print Dumper($result);
};
if ($@) {
    warn "Exception when calling ContactsApi->contacts_post: $@\n";
}

```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
perl functions/addSingleContact.pl
```