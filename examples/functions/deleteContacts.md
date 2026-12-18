# Delete Contacts

This guide will walk you through steps of deleting several contacts from your account in one call using the Perl library. To delete one contact by its email address, see [deleteContact](deleteContact.md).

*Required Access Level: ModifyContacts*

## What's a contact?
When using Elastic Email, you send emails to contacts – recipients who receive your emails. Contacts can be grouped by created segments or lists.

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
use ElasticEmail::ContactsApi;
```

Read your API key from the `ELASTICEMAIL_API_KEY` environment variable (remember to check a required access level) and get a client instance. The script stops with an error if the variable is not set:

```perl
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(
    api_key => {'X-Auth-Token' => $api_key},
);
```

> Find out more by checking our API's documentation: https://docs.elasticemail.com/docs/api-reference/v5/contacts/delete-contacts

Create an `ContactSelectionByEmails` object with the emails of the contacts to delete (load `ElasticEmail::Object::ContactSelectionByEmails` too):

```perl
my $contact_selection_by_emails = ElasticEmail::Object::ContactSelectionByEmails->new();
$contact_selection_by_emails->emails(['johnsmith@domain.com', 'johndoe@domain.com']);
```

And finally, call `contacts_delete_post` method from the API to delete the contacts:

```perl
$api_instance->contacts_delete_post(contact_selection_by_emails => $contact_selection_by_emails);
```

## The whole code to copy and paste:
```perl
use Data::Dumper;
use ElasticEmail::Object::ContactSelectionByEmails;
use ElasticEmail::ContactsApi;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::ContactsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $contact_selection_by_emails = ElasticEmail::Object::ContactSelectionByEmails->new(); # ContactSelectionByEmails | Provide either rule or a list of emails, not both.
$contact_selection_by_emails->emails(['johnsmith@domain.com', 'johndoe@domain.com']);

eval {
    $api_instance->contacts_delete_post(contact_selection_by_emails => $contact_selection_by_emails);
    print Dumper('Contacts deleted');
};
if ($@) {
    warn "Exception when calling ContactsApi->contacts_delete_post: $@\n";
}
```

## Run the code
```
export ELASTICEMAIL_API_KEY=your-api-key
perl functions/deleteContacts.pl
```
