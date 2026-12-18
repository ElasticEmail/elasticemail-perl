<!-- BEGIN GENERATED:logo -->
<div align="center">

<img src=".github/ee-logo.png" alt="Elastic Email" width="96" />
<!-- END GENERATED:logo -->

# Elastic Email Perl SDK

<!-- BEGIN GENERATED:header -->
The official Perl client library for the [Elastic Email](https://elasticemail.com) REST API v5.

[![Perl](https://img.shields.io/badge/Perl-5.10%2B-39457E?logo=perl&logoColor=white)](https://www.perl.org/get.html)
[![API](https://img.shields.io/badge/API-v5-0A7BBB)](https://docs.elasticemail.com/docs/api-reference/v5)
[![OpenAPI Generator](https://img.shields.io/badge/generated%20by-OpenAPI%20Generator-6BA539?logo=openapiinitiative&logoColor=white)](https://openapi-generator.tech)
[![MCP](https://img.shields.io/badge/MCP-compatible-5A45FF)](#use-with-ai-agents)
[![License: MIT](https://img.shields.io/github/license/ElasticEmail/elasticemail-perl?color=yellow)](LICENSE)

[![Latest release](https://img.shields.io/github/v/release/ElasticEmail/elasticemail-perl?logo=github&label=release)](https://github.com/ElasticEmail/elasticemail-perl/releases)
[![Last commit](https://img.shields.io/github/last-commit/ElasticEmail/elasticemail-perl?logo=github)](https://github.com/ElasticEmail/elasticemail-perl/commits/master)
[![Open issues](https://img.shields.io/github/issues/ElasticEmail/elasticemail-perl?logo=github)](https://github.com/ElasticEmail/elasticemail-perl/issues)
[![GitHub stars](https://img.shields.io/github/stars/ElasticEmail/elasticemail-perl?style=flat&logo=github)](https://github.com/ElasticEmail/elasticemail-perl/stargazers)

[What it does](#what-it-does) •
[Installation](#installation) •
[Quick start](#quick-start) •
[Examples](#more-examples) •
[API reference](#api-reference) •
[Models](#models) •
[Contributing](#contributing)

</div>

---
<!-- END GENERATED:header -->

<p align="center">
  <img src=".github/quickstart.gif" alt="Sending a transactional email and loading delivery statistics with the Elastic Email Perl SDK" width="820" />
</p>

## What it does

Elastic Email sends email for businesses: the receipts, password resets and other messages an app sends one at a time, and the newsletters and campaigns that go out to a whole contact list.

This library lets your own software use Elastic Email without anyone opening the Elastic Email app. It could send an order confirmation the moment someone buys, add every new sign-up to a mailing list, pause a campaign when a product sells out, or put last week's open and click numbers on your company dashboard.

You'll need an Elastic Email account with an API key, and someone comfortable writing Perl. If you'd rather have an AI assistant such as Claude do this work, see [Use with AI agents](#use-with-ai-agents). That route needs no programming.

## What you can do

You can send one email or thousands, with your own content or a saved template, and attach files. Every send gets a transaction ID that you can use later to see what happened to it.

Contacts can be added, updated, imported from a CSV file and exported. You can group them into lists, or into segments that follow a rule, such as everyone who opened an email in the last 30 days. Campaigns go out to those lists and segments, and you can schedule them, pause them or split-test versions against each other.

Statistics show how many emails were delivered, opened, clicked or bounced, for the whole account or for one campaign, and the event log has the same detail for each message. Addresses that bounced or unsubscribed go on a suppression list, so you don't email them again by mistake. You can also check that addresses are valid before you send to them.

Elastic Email can tell your software when something happens to a message, such as a delivery, an open or a bounce, by posting it to a web address you choose (a webhook). Email that arrives at your domain can be forwarded or passed to your server too.

Setup is covered as well: verifying your sending domains, managing API keys, and running sub-accounts for clients or teams.

### For Perl developers

- **Transactional and bulk email.** Send single messages, bulk campaigns or CSV merge-file sends.
- **Safe retries.** Pass an optional `Idempotency-Key` to a send, so a retried request returns the first result instead of sending the email twice.
- **Contacts, lists and segments.** Add, update, import, export and bulk-delete contacts.
- **Campaigns and automations.** Create, update, pause and trigger automations for a contact.
- **Templates, files and attachments.** Manage templates and uploaded files.
- **Domains.** Verify sending domains and check SPF, DKIM, tracking and certificate status.
- **Webhooks and inbound routes.** Receive delivery events, optionally signed with HMAC-SHA256 and sent as JSON, and route incoming mail.
- **Statistics, events and suppressions.** Track delivery, bounces, complaints and unsubscribes.
- **Subaccounts and security.** Manage subaccounts and API keys.
- **Plain Perl or Moose.** Use the API classes directly, through `ElasticEmail::ApiFactory`, or as a Moose role with `ElasticEmail::Role`.

## How it works

<p align="center">
  <img src=".github/how-it-works.svg" alt="Your app calls the Elastic Email REST API through this SDK, AI agents use the hosted MCP server, and Elastic Email posts message events to your webhook endpoint" width="900" />
</p>

Your program talks to Elastic Email through this library, using an API key. AI assistants such as Claude can do many of the same things through the Elastic Email MCP server. When something happens to a message you sent, Elastic Email can post the news straight to your server as a webhook, or your program can read it from the event log later. Webhooks can be signed, so your server can check they really came from Elastic Email.

## Requirements

| Component | Version |
| --- | --- |
| Perl | 5.10 or later (CI runs 5.28) |
| Dependencies | Listed in [`cpanfile`](cpanfile): `LWP::UserAgent`, `JSON` (>= 2.00, < 2.80), `Class::Accessor`, `DateTime`, `Log::Any`, `URI::Query`, `Module::Runtime`, `Module::Find`, `Moose::Role` |

You'll also need an Elastic Email **API key**. You can create one in your [API settings](https://app.elasticemail.com/marketing/settings/new/manage-api). Each endpoint's documentation lists the access level it needs.

## Installation

The SDK is distributed from this GitHub repository. Clone it and install the dependencies from the `cpanfile` with [cpanminus](https://metacpan.org/pod/App::cpanminus):

<!-- BEGIN GENERATED:install -->
```bash
git clone https://github.com/ElasticEmail/elasticemail-perl.git
cd elasticemail-perl
cpanm --installdeps .
```
<!-- END GENERATED:install -->

Then add the `lib` directory to your include path, either in your script:

```perl
use lib '/path/to/elasticemail-perl/lib';
```

or with an environment variable:

```bash
export PERL5LIB=/path/to/elasticemail-perl/lib:$PERL5LIB
```

> [!NOTE]
> The `ElasticEmail` distribution on CPAN is an older, unrelated client for the legacy API. Use this repository for API v5.

## Quick start

> [!IMPORTANT]
> Elastic Email only sends from verified domains. Before your first send, [verify your sending domain](https://docs.elasticemail.com/docs/verify-domain) and use an address on that domain as the sender.

### Configure the client

```perl
use strict;
use warnings;

use ElasticEmail::EmailsApi;

my $emails = ElasticEmail::EmailsApi->new(
    api_key => { 'X-Auth-Token' => $ENV{ELASTICEMAIL_API_KEY} },
);
```

> [!TIP]
> Keep your API key out of source code. Load it from an environment variable or a secrets manager.

Every API class (`ElasticEmail::ContactsApi`, `ElasticEmail::CampaignsApi`, …) takes the same options. To share one configured client between them, create an `ElasticEmail::ApiClient` and pass it to each constructor, or use `ElasticEmail::ApiFactory`:

```perl
use ElasticEmail::ApiFactory;

my $api_factory = ElasticEmail::ApiFactory->new(
    api_key => { 'X-Auth-Token' => $ENV{ELASTICEMAIL_API_KEY} },
);
my $contacts = $api_factory->get_api('Contacts');
```

### Send a transactional email

```perl
use JSON;
use ElasticEmail::Object::TransactionalEmail;
use ElasticEmail::Object::TransactionalEmailRecipients;
use ElasticEmail::Object::EmailContent;
use ElasticEmail::Object::EmailBodyPart;

my $message = ElasticEmail::Object::TransactionalEmail->new(
    Recipients => ElasticEmail::Object::TransactionalEmailRecipients->new(
        To => ['john.doe@example.com'],
    ),
    Content => ElasticEmail::Object::EmailContent->new(
        From    => 'My App <no-reply@yourdomain.com>',
        Subject => 'Welcome aboard!',
        Body    => [
            ElasticEmail::Object::EmailBodyPart->new(
                ContentType => 'Html',
                Content     => '<h1>Hello!</h1><p>Thanks for signing up.</p>',
            ),
            ElasticEmail::Object::EmailBodyPart->new(
                ContentType => 'PlainText',
                Content     => 'Hello! Thanks for signing up.',
            ),
        ],
    ),
);

my $result = eval {
    $emails->emails_transactional_post(transactional_email => $message);
};
if ($@) {
    # "API Exception(401): Unauthorized" followed by the problem+json body, whose code says why
    my ($status, $body) = $@ =~ /^API Exception\((\d+)\)[^\n]*\n(.*)/s;
    my $code = $body ? eval { decode_json($body)->{code} } : undef;
    warn $status ? "Elastic Email API error: $status " . ($code // '') . "\n" : "Elastic Email API error: $@";
} else {
    printf "Sent. TransactionID: %s, MessageID: %s\n",
        $result->data->transaction_id, $result->data->message_id;
}
```

Model constructors take the API's field names (`To`, `From`, `ContentType`). After construction, use the snake_case accessors (`$result->data->transaction_id`, `$content->template_name('…')`). Every response is an envelope with the result in `data`; a failed call dies with the HTTP status and an `application/problem+json` body whose `code` (such as `unauthenticated` or `validation_failed`) says why.

The `From` address must use a domain you've [verified in your Elastic Email account](https://docs.elasticemail.com/docs/verify-domain).

### Retry a send safely (Idempotency-Key)

```perl
use UUID::Tiny ':std';

# One key per logical send. Reuse it only when you retry this same send.
my $idempotency_key = create_uuid_as_string(UUID_V4);

# After a timeout or connection error, call this again with the same message and the same key.
my $result = $emails->emails_transactional_post(
    transactional_email => $message,
    idempotency_key     => $idempotency_key,
);
printf "TransactionID: %s\n", $result->data->transaction_id;
```

If the same key arrives again with the same request within 24 hours, Elastic Email returns the stored response of the first one (same `TransactionId` and `MessageId`) and doesn't send or charge again. Retry with an identical body: the same key with a different body gets `422` (`idempotency_key_reused`), and a retry while the first request is still running gets `409` (`idempotency_key_in_progress`). A `503` (`idempotency_key_unconfirmed`) means the key couldn't be checked, so wait as the problem's `poll` says and retry with the same key. `emails_post`, `emails_merge_file_post` and the `…_with_attachments_post` sends take the same `idempotency_key` argument, sends without it work as before, and any UUID v4 generator works in place of [`UUID::Tiny`](https://metacpan.org/pod/UUID::Tiny).

### Send from a template with merge fields

```perl
use ElasticEmail::Object::EmailMergeField;

my $message = ElasticEmail::Object::TransactionalEmail->new(
    Recipients => ElasticEmail::Object::TransactionalEmailRecipients->new(
        To => ['john.doe@example.com'],
    ),
    Content => ElasticEmail::Object::EmailContent->new(
        From         => 'My App <no-reply@yourdomain.com>',
        TemplateName => 'welcome-template',
        Merge        => [
            ElasticEmail::Object::EmailMergeField->new(Name => 'firstname', Value => 'John'),
        ],
    ),
);

$emails->emails_transactional_post(transactional_email => $message);
```

### Timeouts and proxies

The client uses [`LWP::UserAgent`](https://metacpan.org/pod/LWP::UserAgent). Set the request timeout (in seconds, default 180) through the configuration, and configure a proxy on the user agent:

```perl
my $emails = ElasticEmail::EmailsApi->new(
    api_key      => { 'X-Auth-Token' => $ENV{ELASTICEMAIL_API_KEY} },
    http_timeout => 60,
);

$emails->{api_client}{ua}->proxy(['http', 'https'], 'http://myProxyUrl:80/');
```

### Create a signed webhook

Webhooks can sign every request with HMAC-SHA256 and send events as a `POST` with a JSON body. Both options are set when you create the webhook and can't be changed later. Webhooks created without them send unsigned `GET` requests.

```perl
use ElasticEmail::WebhooksApi;
use ElasticEmail::Object::WebhookToAdd;
use ElasticEmail::Object::WebhookEventsToAdd;

my $webhooks = ElasticEmail::WebhooksApi->new(
    api_key => { 'X-Auth-Token' => $ENV{ELASTICEMAIL_API_KEY} },
);

my $webhook = $webhooks->webhooks_post(
    webhook_to_add => ElasticEmail::Object::WebhookToAdd->new(
        Name           => 'my-webhook',
        Url            => 'https://your-app.example.com/webhook',
        Events         => ElasticEmail::Object::WebhookEventsToAdd->new(
            Sent    => 1,
            Opened  => 1,
            Clicked => 1,
        ),
        SigningEnabled => 1,
        DeliveryMethod => 'PostJson',
    ),
);

# Returned only now: store it, e.g. as ELASTICEMAIL_WEBHOOK_SECRET.
print $webhook->data->signing_secret, "\n";
```

`SigningSecret` is returned only when the webhook is created and when you rotate it with `webhooks_by_webhookid_secret_rotate_post`, so store it right away. Each signed request carries `X-ElasticEmail-Timestamp`, `X-ElasticEmail-Webhook-Id` and `X-ElasticEmail-Signature`, a comma-separated list of `v1=<hex>` entries, where the signature is `hex(HMAC-SHA256(secret, "{timestamp}\n{METHOD}\n{path and query}\n{raw body}"))`. Verify it against the raw body before you parse the JSON, reject timestamps more than 5 minutes old, and accept the request when any `v1=` entry matches in a constant-time comparison. The [webhooks guide](https://github.com/ElasticEmail/elasticemail-examples/blob/main/docs/webhooks.md) and the [examples repository](https://github.com/ElasticEmail/elasticemail-examples) have ready-made handlers.

## More examples

More complete, runnable samples are in the **[Elastic Email examples repository](https://github.com/ElasticEmail/elasticemail-examples)**. It covers transactional email, SMTP, webhooks, inbound email, contacts and serverless platforms across 20+ languages and frameworks.

- 📂 [All examples](https://github.com/ElasticEmail/elasticemail-examples)

This repository also includes Perl snippets in [`examples/functions`](examples/functions). See [`examples/README.md`](examples/README.md) for how to run them.

<details>
<summary><strong>Show the Perl snippets</strong></summary>

| Snippet | Readme |
| --- | --- |
| [addBulkContacts](examples/functions/addBulkContacts.pl) | [readme](examples/functions/addBulkContacts.md) |
| [addCampaign](examples/functions/addCampaign.pl) | [readme](examples/functions/addCampaign.md) |
| [addList](examples/functions/addList.pl) | [readme](examples/functions/addList.md) |
| [addSingleContact](examples/functions/addSingleContact.pl) | [readme](examples/functions/addSingleContact.md) |
| [addTemplate](examples/functions/addTemplate.pl) | [readme](examples/functions/addTemplate.md) |
| [deleteCampaign](examples/functions/deleteCampaign.pl) | [readme](examples/functions/deleteCampaign.md) |
| [deleteContact](examples/functions/deleteContact.pl) | [readme](examples/functions/deleteContact.md) |
| [deleteContacts](examples/functions/deleteContacts.pl) | [readme](examples/functions/deleteContacts.md) |
| [deleteList](examples/functions/deleteList.pl) | [readme](examples/functions/deleteList.md) |
| [deleteTemplate](examples/functions/deleteTemplate.pl) | [readme](examples/functions/deleteTemplate.md) |
| [exportContacts](examples/functions/exportContacts.pl) | [readme](examples/functions/exportContacts.md) |
| [loadCampaign](examples/functions/loadCampaign.pl) | [readme](examples/functions/loadCampaign.md) |
| [loadCampaigns](examples/functions/loadCampaigns.pl) | [readme](examples/functions/loadCampaigns.md) |
| [loadCampaignsStats](examples/functions/loadCampaignsStats.pl) | [readme](examples/functions/loadCampaignsStats.md) |
| [loadChannelsStats](examples/functions/loadChannelsStats.pl) | [readme](examples/functions/loadChannelsStats.md) |
| [loadList](examples/functions/loadList.pl) | [readme](examples/functions/loadList.md) |
| [loadStatistics](examples/functions/loadStatistics.pl) | [readme](examples/functions/loadStatistics.md) |
| [loadTemplate](examples/functions/loadTemplate.pl) | [readme](examples/functions/loadTemplate.md) |
| [sendBulkEmails](examples/functions/sendBulkEmails.pl) | [readme](examples/functions/sendBulkEmails.md) |
| [sendTransactionalEmails](examples/functions/sendTransactionalEmails.pl) | [readme](examples/functions/sendTransactionalEmails.md) |
| [updateCampaign](examples/functions/updateCampaign.pl) | [readme](examples/functions/updateCampaign.md) |
| [uploadContacts](examples/functions/uploadContacts.pl) | [readme](examples/functions/uploadContacts.md) |

</details>

## Authentication

| Scheme | Header | Used for |
| --- | --- | --- |
| `apikey` | `X-Auth-Token` | All API calls |

Pass the key as `api_key => { 'X-Auth-Token' => $ENV{ELASTICEMAIL_API_KEY} }`. A missing, unknown or expired key fails with `401` and the code `unauthenticated`.

## Use with AI agents

Elastic Email hosts an MCP server at `https://mcp.elasticemail.com`. Connect Claude, Cursor, VS Code or another MCP client to it and sign in with your Elastic Email account, or send an API key in the `X-Auth-Token` header. The assistant can then send email, manage contacts, lists, segments and campaigns, and read campaign statistics for you. Setup for each client is in [elasticemail-mcp-server](https://github.com/ElasticEmail/elasticemail-mcp-server).

Things to ask an agent once it's connected:

- "How did my campaigns do this month? Rank them by click rate."
- "Add jane@example.com and tom@example.com to the Newsletter list."
- "Send a test of the Spring Sale template to me at me@example.com."
- "Pause the Black Friday campaign and tell me how many people it has reached so far."

## API limits

<!-- BEGIN GENERATED:api-limits -->
- Up to **20 concurrent connections** per account. Past the rate limit the API returns `429` with the code `rate_limited`: wait the `poll.after_seconds` it gives and retry
- A request with no response for about **50 seconds** fails with a gateway error (`5xx`)
- Up to **50 recipients** per `POST /emails/transactional` and **1000 contacts or suppressions** per upload (`413` above that). For more recipients, send one bulk `POST /emails`
<!-- END GENERATED:api-limits -->

## API reference

<!-- BEGIN GENERATED:api-reference -->
All URIs are relative to `https://api.elasticemail.com/v5`. The SDK covers **130 endpoints** across 16 API classes: `CampaignsApi`, `ContactsApi`, `DomainsApi`, `EmailsApi`, `EventsApi`, `FilesApi`, `InboundRoutesApi`, `ListsApi`, `SecurityApi`, `SegmentsApi`, `StatisticsApi`, `SubAccountsApi`, `SuppressionsApi`, `TemplatesApi`, `VerificationsApi` and `WebhooksApi`. Each class lives in the `ElasticEmail::` namespace (e.g. `ElasticEmail::EmailsApi`).

<details>
<summary><strong>Show all endpoints</strong></summary>

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*CampaignsApi* | [**campaigns_automation_by_automationname_trigger_post**](docs/CampaignsApi.md#campaigns_automation_by_automationname_trigger_post) | **POST** /campaigns/automation/{automationName}/trigger | Trigger Automation for Contact
*CampaignsApi* | [**campaigns_by_campaignname_delete**](docs/CampaignsApi.md#campaigns_by_campaignname_delete) | **DELETE** /campaigns/{campaignName} | Delete Campaign
*CampaignsApi* | [**campaigns_by_campaignname_get**](docs/CampaignsApi.md#campaigns_by_campaignname_get) | **GET** /campaigns/{campaignName} | Load Campaign
*CampaignsApi* | [**campaigns_by_campaignname_pause_put**](docs/CampaignsApi.md#campaigns_by_campaignname_pause_put) | **PUT** /campaigns/{campaignName}/pause | Pause Campaign
*CampaignsApi* | [**campaigns_by_campaignname_put**](docs/CampaignsApi.md#campaigns_by_campaignname_put) | **PUT** /campaigns/{campaignName} | Update Campaign
*CampaignsApi* | [**campaigns_get**](docs/CampaignsApi.md#campaigns_get) | **GET** /campaigns | List Campaigns
*CampaignsApi* | [**campaigns_post**](docs/CampaignsApi.md#campaigns_post) | **POST** /campaigns | Add Campaign
*ContactsApi* | [**contacts_by_email_delete**](docs/ContactsApi.md#contacts_by_email_delete) | **DELETE** /contacts/{email} | Delete Contact
*ContactsApi* | [**contacts_by_email_get**](docs/ContactsApi.md#contacts_by_email_get) | **GET** /contacts/{email} | Get Contact
*ContactsApi* | [**contacts_by_email_history_get**](docs/ContactsApi.md#contacts_by_email_history_get) | **GET** /contacts/{email}/history | Load Contact History
*ContactsApi* | [**contacts_by_email_patch**](docs/ContactsApi.md#contacts_by_email_patch) | **PATCH** /contacts/{email} | Update Contact
*ContactsApi* | [**contacts_delete_by_rule_post**](docs/ContactsApi.md#contacts_delete_by_rule_post) | **POST** /contacts/delete/by-rule | Delete Contacts by Rule
*ContactsApi* | [**contacts_delete_post**](docs/ContactsApi.md#contacts_delete_post) | **POST** /contacts/delete | Delete Contacts
*ContactsApi* | [**contacts_export_all_post**](docs/ContactsApi.md#contacts_export_all_post) | **POST** /contacts/export/all | Export All Contacts
*ContactsApi* | [**contacts_export_by_id_status_get**](docs/ContactsApi.md#contacts_export_by_id_status_get) | **GET** /contacts/export/{id}/status | Get Contact Export Status
*ContactsApi* | [**contacts_export_by_rule_post**](docs/ContactsApi.md#contacts_export_by_rule_post) | **POST** /contacts/export/by-rule | Export Contacts by Rule
*ContactsApi* | [**contacts_export_post**](docs/ContactsApi.md#contacts_export_post) | **POST** /contacts/export | Export Contacts
*ContactsApi* | [**contacts_get**](docs/ContactsApi.md#contacts_get) | **GET** /contacts | List Contacts
*ContactsApi* | [**contacts_import_from_url_post**](docs/ContactsApi.md#contacts_import_from_url_post) | **POST** /contacts/import/from-url | Import Contacts from URL
*ContactsApi* | [**contacts_import_post**](docs/ContactsApi.md#contacts_import_post) | **POST** /contacts/import | Import Contacts
*ContactsApi* | [**contacts_post**](docs/ContactsApi.md#contacts_post) | **POST** /contacts | Add Contacts
*DomainsApi* | [**domains_by_domain_delete**](docs/DomainsApi.md#domains_by_domain_delete) | **DELETE** /domains/{domain} | Delete Domain
*DomainsApi* | [**domains_by_domain_dkim_post**](docs/DomainsApi.md#domains_by_domain_dkim_post) | **POST** /domains/{domain}/dkim | Generate DKIM Keys
*DomainsApi* | [**domains_by_domain_get**](docs/DomainsApi.md#domains_by_domain_get) | **GET** /domains/{domain} | Load Domain
*DomainsApi* | [**domains_by_domain_put**](docs/DomainsApi.md#domains_by_domain_put) | **PUT** /domains/{domain} | Update Domain
*DomainsApi* | [**domains_by_domain_restricted_get**](docs/DomainsApi.md#domains_by_domain_restricted_get) | **GET** /domains/{domain}/restricted | Check Domain Restriction
*DomainsApi* | [**domains_by_domain_verification_put**](docs/DomainsApi.md#domains_by_domain_verification_put) | **PUT** /domains/{domain}/verification | Verify Domain
*DomainsApi* | [**domains_by_email_default_patch**](docs/DomainsApi.md#domains_by_email_default_patch) | **PATCH** /domains/{email}/default | Set Default Sender
*DomainsApi* | [**domains_get**](docs/DomainsApi.md#domains_get) | **GET** /domains | List Domains
*DomainsApi* | [**domains_post**](docs/DomainsApi.md#domains_post) | **POST** /domains | Add Domain
*EmailsApi* | [**emails_by_messageid_view_get**](docs/EmailsApi.md#emails_by_messageid_view_get) | **GET** /emails/{messageId}/view | View Email
*EmailsApi* | [**emails_by_transactionid_status_get**](docs/EmailsApi.md#emails_by_transactionid_status_get) | **GET** /emails/{transactionId}/status | Get Send Status
*EmailsApi* | [**emails_merge_file_post**](docs/EmailsApi.md#emails_merge_file_post) | **POST** /emails/merge-file | Send Email To A CSV File
*EmailsApi* | [**emails_post**](docs/EmailsApi.md#emails_post) | **POST** /emails | Send Bulk Email
*EmailsApi* | [**emails_transactional_post**](docs/EmailsApi.md#emails_transactional_post) | **POST** /emails/transactional | Send Transactional Email
*EmailsApi* | [**emails_transactional_with_attachments_post**](docs/EmailsApi.md#emails_transactional_with_attachments_post) | **POST** /emails/transactional/with-attachments | Send Transactional Email With Attachments
*EmailsApi* | [**emails_with_attachments_post**](docs/EmailsApi.md#emails_with_attachments_post) | **POST** /emails/with-attachments | Send Bulk Email With Attachments
*EventsApi* | [**events_by_transactionid_get**](docs/EventsApi.md#events_by_transactionid_get) | **GET** /events/{transactionId} | List Transaction Events
*EventsApi* | [**events_channels_by_name_export_post**](docs/EventsApi.md#events_channels_by_name_export_post) | **POST** /events/channels/{name}/export | Export Channel Events
*EventsApi* | [**events_channels_by_name_get**](docs/EventsApi.md#events_channels_by_name_get) | **GET** /events/channels/{name} | List Channel Events
*EventsApi* | [**events_channels_export_by_id_status_get**](docs/EventsApi.md#events_channels_export_by_id_status_get) | **GET** /events/channels/export/{id}/status | Get Channel Event Export Status
*EventsApi* | [**events_export_by_id_status_get**](docs/EventsApi.md#events_export_by_id_status_get) | **GET** /events/export/{id}/status | Get Event Export Status
*EventsApi* | [**events_export_post**](docs/EventsApi.md#events_export_post) | **POST** /events/export | Export Events
*EventsApi* | [**events_get**](docs/EventsApi.md#events_get) | **GET** /events | List Events
*EventsApi* | [**events_messages_by_msgid_get**](docs/EventsApi.md#events_messages_by_msgid_get) | **GET** /events/messages/{msgid} | Load Message Event History
*FilesApi* | [**files_by_name_delete**](docs/FilesApi.md#files_by_name_delete) | **DELETE** /files/{name} | Delete File
*FilesApi* | [**files_by_name_get**](docs/FilesApi.md#files_by_name_get) | **GET** /files/{name} | Download File
*FilesApi* | [**files_by_name_info_get**](docs/FilesApi.md#files_by_name_info_get) | **GET** /files/{name}/info | Load File Details
*FilesApi* | [**files_get**](docs/FilesApi.md#files_get) | **GET** /files | List Files
*FilesApi* | [**files_post**](docs/FilesApi.md#files_post) | **POST** /files | Upload File
*InboundRoutesApi* | [**inboundroutes_by_routeid_delete**](docs/InboundRoutesApi.md#inboundroutes_by_routeid_delete) | **DELETE** /inbound-routes/{routeId} | Delete Inbound Route
*InboundRoutesApi* | [**inboundroutes_by_routeid_get**](docs/InboundRoutesApi.md#inboundroutes_by_routeid_get) | **GET** /inbound-routes/{routeId} | Load Inbound Route
*InboundRoutesApi* | [**inboundroutes_by_routeid_patch**](docs/InboundRoutesApi.md#inboundroutes_by_routeid_patch) | **PATCH** /inbound-routes/{routeId} | Update Inbound Route
*InboundRoutesApi* | [**inboundroutes_get**](docs/InboundRoutesApi.md#inboundroutes_get) | **GET** /inbound-routes | List Inbound Routes
*InboundRoutesApi* | [**inboundroutes_order_put**](docs/InboundRoutesApi.md#inboundroutes_order_put) | **PUT** /inbound-routes/order | Change Inbound Route Order
*InboundRoutesApi* | [**inboundroutes_post**](docs/InboundRoutesApi.md#inboundroutes_post) | **POST** /inbound-routes | Add Inbound Route
*ListsApi* | [**lists_by_listname_contacts_all_post**](docs/ListsApi.md#lists_by_listname_contacts_all_post) | **POST** /lists/{listName}/contacts/all | Add All Contacts to List
*ListsApi* | [**lists_by_listname_contacts_by_rule_post**](docs/ListsApi.md#lists_by_listname_contacts_by_rule_post) | **POST** /lists/{listName}/contacts/by-rule | Add Contacts to List by Rule
*ListsApi* | [**lists_by_listname_contacts_get**](docs/ListsApi.md#lists_by_listname_contacts_get) | **GET** /lists/{listName}/contacts | List Contacts in List
*ListsApi* | [**lists_by_listname_contacts_post**](docs/ListsApi.md#lists_by_listname_contacts_post) | **POST** /lists/{listName}/contacts | Add Contacts to List
*ListsApi* | [**lists_by_listname_contacts_remove_all_post**](docs/ListsApi.md#lists_by_listname_contacts_remove_all_post) | **POST** /lists/{listName}/contacts/remove/all | Remove All Contacts from List
*ListsApi* | [**lists_by_listname_contacts_remove_by_rule_post**](docs/ListsApi.md#lists_by_listname_contacts_remove_by_rule_post) | **POST** /lists/{listName}/contacts/remove/by-rule | Remove Contacts from List by Rule
*ListsApi* | [**lists_by_listname_contacts_remove_post**](docs/ListsApi.md#lists_by_listname_contacts_remove_post) | **POST** /lists/{listName}/contacts/remove | Remove Contacts from List
*ListsApi* | [**lists_by_listname_delete**](docs/ListsApi.md#lists_by_listname_delete) | **DELETE** /lists/{listName} | Delete List
*ListsApi* | [**lists_by_listname_get**](docs/ListsApi.md#lists_by_listname_get) | **GET** /lists/{listName} | Get List
*ListsApi* | [**lists_by_listname_patch**](docs/ListsApi.md#lists_by_listname_patch) | **PATCH** /lists/{listName} | Update List
*ListsApi* | [**lists_get**](docs/ListsApi.md#lists_get) | **GET** /lists | List Lists
*ListsApi* | [**lists_post**](docs/ListsApi.md#lists_post) | **POST** /lists | Add List
*SecurityApi* | [**security_apikeys_by_name_delete**](docs/SecurityApi.md#security_apikeys_by_name_delete) | **DELETE** /security/apikeys/{name} | Delete API Key
*SecurityApi* | [**security_apikeys_by_name_get**](docs/SecurityApi.md#security_apikeys_by_name_get) | **GET** /security/apikeys/{name} | Load API Key
*SecurityApi* | [**security_apikeys_by_name_patch**](docs/SecurityApi.md#security_apikeys_by_name_patch) | **PATCH** /security/apikeys/{name} | Update API Key
*SecurityApi* | [**security_apikeys_get**](docs/SecurityApi.md#security_apikeys_get) | **GET** /security/apikeys | List API Keys
*SecurityApi* | [**security_apikeys_post**](docs/SecurityApi.md#security_apikeys_post) | **POST** /security/apikeys | Add API Key
*SecurityApi* | [**security_smtp_by_name_delete**](docs/SecurityApi.md#security_smtp_by_name_delete) | **DELETE** /security/smtp/{name} | Delete SMTP Credential
*SecurityApi* | [**security_smtp_by_name_get**](docs/SecurityApi.md#security_smtp_by_name_get) | **GET** /security/smtp/{name} | Load SMTP Credential
*SecurityApi* | [**security_smtp_by_name_patch**](docs/SecurityApi.md#security_smtp_by_name_patch) | **PATCH** /security/smtp/{name} | Update SMTP Credential
*SecurityApi* | [**security_smtp_get**](docs/SecurityApi.md#security_smtp_get) | **GET** /security/smtp | List SMTP Credentials
*SecurityApi* | [**security_smtp_post**](docs/SecurityApi.md#security_smtp_post) | **POST** /security/smtp | Add SMTP Credential
*SegmentsApi* | [**segments_by_segmentname_delete**](docs/SegmentsApi.md#segments_by_segmentname_delete) | **DELETE** /segments/{segmentName} | Delete Segment
*SegmentsApi* | [**segments_by_segmentname_get**](docs/SegmentsApi.md#segments_by_segmentname_get) | **GET** /segments/{segmentName} | Get Segment
*SegmentsApi* | [**segments_by_segmentname_patch**](docs/SegmentsApi.md#segments_by_segmentname_patch) | **PATCH** /segments/{segmentName} | Update Segment
*SegmentsApi* | [**segments_get**](docs/SegmentsApi.md#segments_get) | **GET** /segments | List Segments
*SegmentsApi* | [**segments_post**](docs/SegmentsApi.md#segments_post) | **POST** /segments | Add Segment
*StatisticsApi* | [**statistics_campaigns_by_name_get**](docs/StatisticsApi.md#statistics_campaigns_by_name_get) | **GET** /statistics/campaigns/{name} | Load Campaign Statistics
*StatisticsApi* | [**statistics_campaigns_get**](docs/StatisticsApi.md#statistics_campaigns_get) | **GET** /statistics/campaigns | List Campaign Statistics
*StatisticsApi* | [**statistics_channels_by_name_get**](docs/StatisticsApi.md#statistics_channels_by_name_get) | **GET** /statistics/channels/{name} | Load Channel Statistics
*StatisticsApi* | [**statistics_channels_get**](docs/StatisticsApi.md#statistics_channels_get) | **GET** /statistics/channels | List Channel Statistics
*StatisticsApi* | [**statistics_get**](docs/StatisticsApi.md#statistics_get) | **GET** /statistics | Load Account Statistics
*SubAccountsApi* | [**subaccounts_by_email_credits_patch**](docs/SubAccountsApi.md#subaccounts_by_email_credits_patch) | **PATCH** /subaccounts/{email}/credits | Change Subaccount Credits
*SubAccountsApi* | [**subaccounts_by_email_delete**](docs/SubAccountsApi.md#subaccounts_by_email_delete) | **DELETE** /subaccounts/{email} | Request Subaccount Deletion
*SubAccountsApi* | [**subaccounts_by_email_get**](docs/SubAccountsApi.md#subaccounts_by_email_get) | **GET** /subaccounts/{email} | Load Subaccount
*SubAccountsApi* | [**subaccounts_by_email_settings_email_patch**](docs/SubAccountsApi.md#subaccounts_by_email_settings_email_patch) | **PATCH** /subaccounts/{email}/settings/email | Update Subaccount Email Settings
*SubAccountsApi* | [**subaccounts_get**](docs/SubAccountsApi.md#subaccounts_get) | **GET** /subaccounts | List Subaccounts
*SubAccountsApi* | [**subaccounts_post**](docs/SubAccountsApi.md#subaccounts_post) | **POST** /subaccounts | Add Subaccount
*SuppressionsApi* | [**suppressions_bounces_get**](docs/SuppressionsApi.md#suppressions_bounces_get) | **GET** /suppressions/bounces | List Bounced Suppressions
*SuppressionsApi* | [**suppressions_bounces_import_post**](docs/SuppressionsApi.md#suppressions_bounces_import_post) | **POST** /suppressions/bounces/import | Import Bounced Suppressions
*SuppressionsApi* | [**suppressions_bounces_post**](docs/SuppressionsApi.md#suppressions_bounces_post) | **POST** /suppressions/bounces | Add Bounced Suppressions
*SuppressionsApi* | [**suppressions_by_email_delete**](docs/SuppressionsApi.md#suppressions_by_email_delete) | **DELETE** /suppressions/{email} | Delete Suppression
*SuppressionsApi* | [**suppressions_by_email_get**](docs/SuppressionsApi.md#suppressions_by_email_get) | **GET** /suppressions/{email} | Get Suppression
*SuppressionsApi* | [**suppressions_complaints_get**](docs/SuppressionsApi.md#suppressions_complaints_get) | **GET** /suppressions/complaints | List Complaint Suppressions
*SuppressionsApi* | [**suppressions_complaints_import_post**](docs/SuppressionsApi.md#suppressions_complaints_import_post) | **POST** /suppressions/complaints/import | Import Complaint Suppressions
*SuppressionsApi* | [**suppressions_complaints_post**](docs/SuppressionsApi.md#suppressions_complaints_post) | **POST** /suppressions/complaints | Add Complaint Suppressions
*SuppressionsApi* | [**suppressions_get**](docs/SuppressionsApi.md#suppressions_get) | **GET** /suppressions | List Suppressions
*SuppressionsApi* | [**suppressions_post**](docs/SuppressionsApi.md#suppressions_post) | **POST** /suppressions | Add Suppressions
*SuppressionsApi* | [**suppressions_unsubscribes_get**](docs/SuppressionsApi.md#suppressions_unsubscribes_get) | **GET** /suppressions/unsubscribes | List Unsubscribed Suppressions
*SuppressionsApi* | [**suppressions_unsubscribes_import_post**](docs/SuppressionsApi.md#suppressions_unsubscribes_import_post) | **POST** /suppressions/unsubscribes/import | Import Unsubscribed Suppressions
*SuppressionsApi* | [**suppressions_unsubscribes_post**](docs/SuppressionsApi.md#suppressions_unsubscribes_post) | **POST** /suppressions/unsubscribes | Add Unsubscribed Suppressions
*TemplatesApi* | [**templates_by_templatename_delete**](docs/TemplatesApi.md#templates_by_templatename_delete) | **DELETE** /templates/{templateName} | Delete Template
*TemplatesApi* | [**templates_by_templatename_get**](docs/TemplatesApi.md#templates_by_templatename_get) | **GET** /templates/{templateName} | Get Template
*TemplatesApi* | [**templates_by_templatename_put**](docs/TemplatesApi.md#templates_by_templatename_put) | **PUT** /templates/{templateName} | Update Template
*TemplatesApi* | [**templates_categories_list_get**](docs/TemplatesApi.md#templates_categories_list_get) | **GET** /templates/categories/list | List Templates by Category
*TemplatesApi* | [**templates_get**](docs/TemplatesApi.md#templates_get) | **GET** /templates | List Templates
*TemplatesApi* | [**templates_post**](docs/TemplatesApi.md#templates_post) | **POST** /templates | Add Template
*VerificationsApi* | [**verifications_by_email_delete**](docs/VerificationsApi.md#verifications_by_email_delete) | **DELETE** /verifications/{email} | Delete Email Verification
*VerificationsApi* | [**verifications_by_email_get**](docs/VerificationsApi.md#verifications_by_email_get) | **GET** /verifications/{email} | Get Email Verification
*VerificationsApi* | [**verifications_by_email_post**](docs/VerificationsApi.md#verifications_by_email_post) | **POST** /verifications/{email} | Verify Email
*VerificationsApi* | [**verifications_files_by_id_delete**](docs/VerificationsApi.md#verifications_files_by_id_delete) | **DELETE** /verifications/files/{id} | Delete Verification File
*VerificationsApi* | [**verifications_files_by_id_download_get**](docs/VerificationsApi.md#verifications_files_by_id_download_get) | **GET** /verifications/files/{id}/download | Get Verification File Download
*VerificationsApi* | [**verifications_files_by_id_get**](docs/VerificationsApi.md#verifications_files_by_id_get) | **GET** /verifications/files/{id} | Get Verification File
*VerificationsApi* | [**verifications_files_by_id_results_get**](docs/VerificationsApi.md#verifications_files_by_id_results_get) | **GET** /verifications/files/{id}/results | List Verification File Results
*VerificationsApi* | [**verifications_files_by_id_start_post**](docs/VerificationsApi.md#verifications_files_by_id_start_post) | **POST** /verifications/files/{id}/start | Start Verification File
*VerificationsApi* | [**verifications_files_get**](docs/VerificationsApi.md#verifications_files_get) | **GET** /verifications/files | List Verification Files
*VerificationsApi* | [**verifications_files_post**](docs/VerificationsApi.md#verifications_files_post) | **POST** /verifications/files | Upload Verification File
*VerificationsApi* | [**verifications_get**](docs/VerificationsApi.md#verifications_get) | **GET** /verifications | List Email Verifications
*WebhooksApi* | [**webhooks_by_webhookid_delete**](docs/WebhooksApi.md#webhooks_by_webhookid_delete) | **DELETE** /webhooks/{webhookId} | Delete Webhook
*WebhooksApi* | [**webhooks_by_webhookid_get**](docs/WebhooksApi.md#webhooks_by_webhookid_get) | **GET** /webhooks/{webhookId} | Load Webhook
*WebhooksApi* | [**webhooks_by_webhookid_patch**](docs/WebhooksApi.md#webhooks_by_webhookid_patch) | **PATCH** /webhooks/{webhookId} | Update Webhook
*WebhooksApi* | [**webhooks_by_webhookid_secret_rotate_post**](docs/WebhooksApi.md#webhooks_by_webhookid_secret_rotate_post) | **POST** /webhooks/{webhookId}/secret/rotate | Rotate Webhook Signing Secret
*WebhooksApi* | [**webhooks_get**](docs/WebhooksApi.md#webhooks_get) | **GET** /webhooks | List Webhooks
*WebhooksApi* | [**webhooks_post**](docs/WebhooksApi.md#webhooks_post) | **POST** /webhooks | Add Webhook

</details>
<!-- END GENERATED:api-reference -->

## Models

<!-- BEGIN GENERATED:models -->
<details>
<summary><strong>Show all 221 models</strong></summary>

- [ElasticEmail::Object::AccessLevel](docs/AccessLevel.md)
- [ElasticEmail::Object::Api5Actor](docs/Api5Actor.md)
- [ElasticEmail::Object::Api5AgentNote](docs/Api5AgentNote.md)
- [ElasticEmail::Object::Api5Blocker](docs/Api5Blocker.md)
- [ElasticEmail::Object::Api5DnsRecord](docs/Api5DnsRecord.md)
- [ElasticEmail::Object::Api5Envelope](docs/Api5Envelope.md)
- [ElasticEmail::Object::Api5Meta](docs/Api5Meta.md)
- [ElasticEmail::Object::Api5NextStep](docs/Api5NextStep.md)
- [ElasticEmail::Object::Api5Operation](docs/Api5Operation.md)
- [ElasticEmail::Object::Api5Page](docs/Api5Page.md)
- [ElasticEmail::Object::Api5Poll](docs/Api5Poll.md)
- [ElasticEmail::Object::Api5Problem](docs/Api5Problem.md)
- [ElasticEmail::Object::Api5RequestBody](docs/Api5RequestBody.md)
- [ElasticEmail::Object::Api5RequestPart](docs/Api5RequestPart.md)
- [ElasticEmail::Object::Api5State](docs/Api5State.md)
- [ElasticEmail::Object::ApiKeyChanges](docs/ApiKeyChanges.md)
- [ElasticEmail::Object::ApiKeyDetails](docs/ApiKeyDetails.md)
- [ElasticEmail::Object::ApiKeyDetailsApi5Envelope](docs/ApiKeyDetailsApi5Envelope.md)
- [ElasticEmail::Object::ApiKeyDetailsListApi5Envelope](docs/ApiKeyDetailsListApi5Envelope.md)
- [ElasticEmail::Object::ApiKeyPreset](docs/ApiKeyPreset.md)
- [ElasticEmail::Object::ApiKeyToAdd](docs/ApiKeyToAdd.md)
- [ElasticEmail::Object::BulkEmail](docs/BulkEmail.md)
- [ElasticEmail::Object::BulkEmailRecipient](docs/BulkEmailRecipient.md)
- [ElasticEmail::Object::CampaignContent](docs/CampaignContent.md)
- [ElasticEmail::Object::CampaignDeliveryOptimization](docs/CampaignDeliveryOptimization.md)
- [ElasticEmail::Object::CampaignDetails](docs/CampaignDetails.md)
- [ElasticEmail::Object::CampaignDetailsApi5Envelope](docs/CampaignDetailsApi5Envelope.md)
- [ElasticEmail::Object::CampaignDetailsListApi5Envelope](docs/CampaignDetailsListApi5Envelope.md)
- [ElasticEmail::Object::CampaignOptions](docs/CampaignOptions.md)
- [ElasticEmail::Object::CampaignRecipients](docs/CampaignRecipients.md)
- [ElasticEmail::Object::CampaignSplitOptimization](docs/CampaignSplitOptimization.md)
- [ElasticEmail::Object::CampaignSplitOptions](docs/CampaignSplitOptions.md)
- [ElasticEmail::Object::CampaignStatus](docs/CampaignStatus.md)
- [ElasticEmail::Object::CampaignToSave](docs/CampaignToSave.md)
- [ElasticEmail::Object::CampaignUtm](docs/CampaignUtm.md)
- [ElasticEmail::Object::ChannelStatisticsSummary](docs/ChannelStatisticsSummary.md)
- [ElasticEmail::Object::ChannelStatisticsSummaryApi5Envelope](docs/ChannelStatisticsSummaryApi5Envelope.md)
- [ElasticEmail::Object::ChannelStatisticsSummaryListApi5Envelope](docs/ChannelStatisticsSummaryListApi5Envelope.md)
- [ElasticEmail::Object::ConsentTracking](docs/ConsentTracking.md)
- [ElasticEmail::Object::ContactActivity](docs/ContactActivity.md)
- [ElasticEmail::Object::ContactAddOutcome](docs/ContactAddOutcome.md)
- [ElasticEmail::Object::ContactAddition](docs/ContactAddition.md)
- [ElasticEmail::Object::ContactAdditions](docs/ContactAdditions.md)
- [ElasticEmail::Object::ContactAdditionsApi5Envelope](docs/ContactAdditionsApi5Envelope.md)
- [ElasticEmail::Object::ContactChanges](docs/ContactChanges.md)
- [ElasticEmail::Object::ContactConsent](docs/ContactConsent.md)
- [ElasticEmail::Object::ContactCustomField](docs/ContactCustomField.md)
- [ElasticEmail::Object::ContactDeleteOutcome](docs/ContactDeleteOutcome.md)
- [ElasticEmail::Object::ContactDeletion](docs/ContactDeletion.md)
- [ElasticEmail::Object::ContactDeletions](docs/ContactDeletions.md)
- [ElasticEmail::Object::ContactDeletionsApi5Envelope](docs/ContactDeletionsApi5Envelope.md)
- [ElasticEmail::Object::ContactDetails](docs/ContactDetails.md)
- [ElasticEmail::Object::ContactDetailsApi5Envelope](docs/ContactDetailsApi5Envelope.md)
- [ElasticEmail::Object::ContactDetailsListApi5Envelope](docs/ContactDetailsListApi5Envelope.md)
- [ElasticEmail::Object::ContactExport](docs/ContactExport.md)
- [ElasticEmail::Object::ContactExportApi5Envelope](docs/ContactExportApi5Envelope.md)
- [ElasticEmail::Object::ContactExportCompressionFormat](docs/ContactExportCompressionFormat.md)
- [ElasticEmail::Object::ContactExportFileFormat](docs/ContactExportFileFormat.md)
- [ElasticEmail::Object::ContactExportStatus](docs/ContactExportStatus.md)
- [ElasticEmail::Object::ContactExportStatusApi5Envelope](docs/ContactExportStatusApi5Envelope.md)
- [ElasticEmail::Object::ContactHistoryEvent](docs/ContactHistoryEvent.md)
- [ElasticEmail::Object::ContactHistoryEventListApi5Envelope](docs/ContactHistoryEventListApi5Envelope.md)
- [ElasticEmail::Object::ContactHistoryEventType](docs/ContactHistoryEventType.md)
- [ElasticEmail::Object::ContactImport](docs/ContactImport.md)
- [ElasticEmail::Object::ContactImportApi5Envelope](docs/ContactImportApi5Envelope.md)
- [ElasticEmail::Object::ContactImportFromUrl](docs/ContactImportFromUrl.md)
- [ElasticEmail::Object::ContactSelectionByEmails](docs/ContactSelectionByEmails.md)
- [ElasticEmail::Object::ContactSelectionByRule](docs/ContactSelectionByRule.md)
- [ElasticEmail::Object::ContactSource](docs/ContactSource.md)
- [ElasticEmail::Object::ContactStatus](docs/ContactStatus.md)
- [ElasticEmail::Object::ContactToAdd](docs/ContactToAdd.md)
- [ElasticEmail::Object::ContactsDeleted](docs/ContactsDeleted.md)
- [ElasticEmail::Object::ContactsDeletedApi5Envelope](docs/ContactsDeletedApi5Envelope.md)
- [ElasticEmail::Object::ContactsToAdd](docs/ContactsToAdd.md)
- [ElasticEmail::Object::CreditChange](docs/CreditChange.md)
- [ElasticEmail::Object::DomainBounces](docs/DomainBounces.md)
- [ElasticEmail::Object::DomainCertificate](docs/DomainCertificate.md)
- [ElasticEmail::Object::DomainCertificateStatus](docs/DomainCertificateStatus.md)
- [ElasticEmail::Object::DomainDetails](docs/DomainDetails.md)
- [ElasticEmail::Object::DomainDetailsApi5Envelope](docs/DomainDetailsApi5Envelope.md)
- [ElasticEmail::Object::DomainDetailsListApi5Envelope](docs/DomainDetailsListApi5Envelope.md)
- [ElasticEmail::Object::DomainDkimRecord](docs/DomainDkimRecord.md)
- [ElasticEmail::Object::DomainDkimRecordApi5Envelope](docs/DomainDkimRecordApi5Envelope.md)
- [ElasticEmail::Object::DomainDnsChecks](docs/DomainDnsChecks.md)
- [ElasticEmail::Object::DomainRestriction](docs/DomainRestriction.md)
- [ElasticEmail::Object::DomainRestrictionApi5Envelope](docs/DomainRestrictionApi5Envelope.md)
- [ElasticEmail::Object::DomainToAdd](docs/DomainToAdd.md)
- [ElasticEmail::Object::DomainToUpdate](docs/DomainToUpdate.md)
- [ElasticEmail::Object::DomainTracking](docs/DomainTracking.md)
- [ElasticEmail::Object::DomainTrackingStatus](docs/DomainTrackingStatus.md)
- [ElasticEmail::Object::DomainTrackingType](docs/DomainTrackingType.md)
- [ElasticEmail::Object::EmailBodyPart](docs/EmailBodyPart.md)
- [ElasticEmail::Object::EmailBodyType](docs/EmailBodyType.md)
- [ElasticEmail::Object::EmailContent](docs/EmailContent.md)
- [ElasticEmail::Object::EmailEncoding](docs/EmailEncoding.md)
- [ElasticEmail::Object::EmailFailureReason](docs/EmailFailureReason.md)
- [ElasticEmail::Object::EmailHeader](docs/EmailHeader.md)
- [ElasticEmail::Object::EmailMergeField](docs/EmailMergeField.md)
- [ElasticEmail::Object::EmailMessage](docs/EmailMessage.md)
- [ElasticEmail::Object::EmailMessageApi5Envelope](docs/EmailMessageApi5Envelope.md)
- [ElasticEmail::Object::EmailMessageAttachment](docs/EmailMessageAttachment.md)
- [ElasticEmail::Object::EmailMessageStatus](docs/EmailMessageStatus.md)
- [ElasticEmail::Object::EmailOptions](docs/EmailOptions.md)
- [ElasticEmail::Object::EmailPredictedVerificationStatus](docs/EmailPredictedVerificationStatus.md)
- [ElasticEmail::Object::EmailRecipientFailure](docs/EmailRecipientFailure.md)
- [ElasticEmail::Object::EmailSendResult](docs/EmailSendResult.md)
- [ElasticEmail::Object::EmailSendResultApi5Envelope](docs/EmailSendResultApi5Envelope.md)
- [ElasticEmail::Object::EmailSettings](docs/EmailSettings.md)
- [ElasticEmail::Object::EmailSettingsChanges](docs/EmailSettingsChanges.md)
- [ElasticEmail::Object::EmailTransactionProgress](docs/EmailTransactionProgress.md)
- [ElasticEmail::Object::EmailTransactionRecipients](docs/EmailTransactionRecipients.md)
- [ElasticEmail::Object::EmailTransactionStatus](docs/EmailTransactionStatus.md)
- [ElasticEmail::Object::EmailTransactionStatusApi5Envelope](docs/EmailTransactionStatusApi5Envelope.md)
- [ElasticEmail::Object::EmailUtm](docs/EmailUtm.md)
- [ElasticEmail::Object::EmailVerification](docs/EmailVerification.md)
- [ElasticEmail::Object::EmailVerificationApi5Envelope](docs/EmailVerificationApi5Envelope.md)
- [ElasticEmail::Object::EmailVerificationListApi5Envelope](docs/EmailVerificationListApi5Envelope.md)
- [ElasticEmail::Object::EmailVerificationStatus](docs/EmailVerificationStatus.md)
- [ElasticEmail::Object::EmailsToSuppress](docs/EmailsToSuppress.md)
- [ElasticEmail::Object::EventDetails](docs/EventDetails.md)
- [ElasticEmail::Object::EventDetailsListApi5Envelope](docs/EventDetailsListApi5Envelope.md)
- [ElasticEmail::Object::EventExport](docs/EventExport.md)
- [ElasticEmail::Object::EventExportApi5Envelope](docs/EventExportApi5Envelope.md)
- [ElasticEmail::Object::EventExportCompressionFormat](docs/EventExportCompressionFormat.md)
- [ElasticEmail::Object::EventExportFileFormat](docs/EventExportFileFormat.md)
- [ElasticEmail::Object::EventExportStatus](docs/EventExportStatus.md)
- [ElasticEmail::Object::EventExportStatusApi5Envelope](docs/EventExportStatusApi5Envelope.md)
- [ElasticEmail::Object::EventHorizon](docs/EventHorizon.md)
- [ElasticEmail::Object::EventMessageCategory](docs/EventMessageCategory.md)
- [ElasticEmail::Object::EventOrderBy](docs/EventOrderBy.md)
- [ElasticEmail::Object::EventType](docs/EventType.md)
- [ElasticEmail::Object::InboundAction](docs/InboundAction.md)
- [ElasticEmail::Object::InboundFilterType](docs/InboundFilterType.md)
- [ElasticEmail::Object::InboundRouteChanges](docs/InboundRouteChanges.md)
- [ElasticEmail::Object::InboundRouteDetails](docs/InboundRouteDetails.md)
- [ElasticEmail::Object::InboundRouteDetailsApi5Envelope](docs/InboundRouteDetailsApi5Envelope.md)
- [ElasticEmail::Object::InboundRouteDetailsListApi5Envelope](docs/InboundRouteDetailsListApi5Envelope.md)
- [ElasticEmail::Object::InboundRouteOrder](docs/InboundRouteOrder.md)
- [ElasticEmail::Object::InboundRouteToAdd](docs/InboundRouteToAdd.md)
- [ElasticEmail::Object::ListChanges](docs/ListChanges.md)
- [ElasticEmail::Object::ListContactChange](docs/ListContactChange.md)
- [ElasticEmail::Object::ListContactChanges](docs/ListContactChanges.md)
- [ElasticEmail::Object::ListContactChangesApi5Envelope](docs/ListContactChangesApi5Envelope.md)
- [ElasticEmail::Object::ListContactEmails](docs/ListContactEmails.md)
- [ElasticEmail::Object::ListContactOutcome](docs/ListContactOutcome.md)
- [ElasticEmail::Object::ListContactRule](docs/ListContactRule.md)
- [ElasticEmail::Object::ListDetails](docs/ListDetails.md)
- [ElasticEmail::Object::ListDetailsApi5Envelope](docs/ListDetailsApi5Envelope.md)
- [ElasticEmail::Object::ListDetailsListApi5Envelope](docs/ListDetailsListApi5Envelope.md)
- [ElasticEmail::Object::ListToAdd](docs/ListToAdd.md)
- [ElasticEmail::Object::ListedTemplateScope](docs/ListedTemplateScope.md)
- [ElasticEmail::Object::MergeFileEmail](docs/MergeFileEmail.md)
- [ElasticEmail::Object::MessageEvent](docs/MessageEvent.md)
- [ElasticEmail::Object::MessageEventHistory](docs/MessageEventHistory.md)
- [ElasticEmail::Object::MessageEventHistoryApi5Envelope](docs/MessageEventHistoryApi5Envelope.md)
- [ElasticEmail::Object::NewApiKey](docs/NewApiKey.md)
- [ElasticEmail::Object::NewApiKeyApi5Envelope](docs/NewApiKeyApi5Envelope.md)
- [ElasticEmail::Object::NewSmtpCredential](docs/NewSmtpCredential.md)
- [ElasticEmail::Object::NewSmtpCredentialApi5Envelope](docs/NewSmtpCredentialApi5Envelope.md)
- [ElasticEmail::Object::SegmentChanges](docs/SegmentChanges.md)
- [ElasticEmail::Object::SegmentDetails](docs/SegmentDetails.md)
- [ElasticEmail::Object::SegmentDetailsApi5Envelope](docs/SegmentDetailsApi5Envelope.md)
- [ElasticEmail::Object::SegmentDetailsListApi5Envelope](docs/SegmentDetailsListApi5Envelope.md)
- [ElasticEmail::Object::SegmentToAdd](docs/SegmentToAdd.md)
- [ElasticEmail::Object::SmtpCredentialChanges](docs/SmtpCredentialChanges.md)
- [ElasticEmail::Object::SmtpCredentialDetails](docs/SmtpCredentialDetails.md)
- [ElasticEmail::Object::SmtpCredentialDetailsApi5Envelope](docs/SmtpCredentialDetailsApi5Envelope.md)
- [ElasticEmail::Object::SmtpCredentialDetailsListApi5Envelope](docs/SmtpCredentialDetailsListApi5Envelope.md)
- [ElasticEmail::Object::SmtpCredentialToAdd](docs/SmtpCredentialToAdd.md)
- [ElasticEmail::Object::StatisticsSummary](docs/StatisticsSummary.md)
- [ElasticEmail::Object::StatisticsSummaryApi5Envelope](docs/StatisticsSummaryApi5Envelope.md)
- [ElasticEmail::Object::StoredFile](docs/StoredFile.md)
- [ElasticEmail::Object::StoredFileApi5Envelope](docs/StoredFileApi5Envelope.md)
- [ElasticEmail::Object::StoredFileListApi5Envelope](docs/StoredFileListApi5Envelope.md)
- [ElasticEmail::Object::SubaccountCreated](docs/SubaccountCreated.md)
- [ElasticEmail::Object::SubaccountCreatedApi5Envelope](docs/SubaccountCreatedApi5Envelope.md)
- [ElasticEmail::Object::SubaccountDetails](docs/SubaccountDetails.md)
- [ElasticEmail::Object::SubaccountDetailsApi5Envelope](docs/SubaccountDetailsApi5Envelope.md)
- [ElasticEmail::Object::SubaccountDetailsListApi5Envelope](docs/SubaccountDetailsListApi5Envelope.md)
- [ElasticEmail::Object::SubaccountStatus](docs/SubaccountStatus.md)
- [ElasticEmail::Object::SubaccountToAdd](docs/SubaccountToAdd.md)
- [ElasticEmail::Object::Suppression](docs/Suppression.md)
- [ElasticEmail::Object::SuppressionApi5Envelope](docs/SuppressionApi5Envelope.md)
- [ElasticEmail::Object::SuppressionImport](docs/SuppressionImport.md)
- [ElasticEmail::Object::SuppressionImportApi5Envelope](docs/SuppressionImportApi5Envelope.md)
- [ElasticEmail::Object::SuppressionListApi5Envelope](docs/SuppressionListApi5Envelope.md)
- [ElasticEmail::Object::SuppressionType](docs/SuppressionType.md)
- [ElasticEmail::Object::SuppressionsAdded](docs/SuppressionsAdded.md)
- [ElasticEmail::Object::SuppressionsAddedApi5Envelope](docs/SuppressionsAddedApi5Envelope.md)
- [ElasticEmail::Object::SuppressionsToAdd](docs/SuppressionsToAdd.md)
- [ElasticEmail::Object::TemplateBodyPart](docs/TemplateBodyPart.md)
- [ElasticEmail::Object::TemplateBodyType](docs/TemplateBodyType.md)
- [ElasticEmail::Object::TemplateCategoryItem](docs/TemplateCategoryItem.md)
- [ElasticEmail::Object::TemplateCategoryItemListApi5Envelope](docs/TemplateCategoryItemListApi5Envelope.md)
- [ElasticEmail::Object::TemplateDetails](docs/TemplateDetails.md)
- [ElasticEmail::Object::TemplateDetailsApi5Envelope](docs/TemplateDetailsApi5Envelope.md)
- [ElasticEmail::Object::TemplateDetailsListApi5Envelope](docs/TemplateDetailsListApi5Envelope.md)
- [ElasticEmail::Object::TemplateListCategory](docs/TemplateListCategory.md)
- [ElasticEmail::Object::TemplateScope](docs/TemplateScope.md)
- [ElasticEmail::Object::TemplateToSave](docs/TemplateToSave.md)
- [ElasticEmail::Object::TemplateType](docs/TemplateType.md)
- [ElasticEmail::Object::TransactionalEmail](docs/TransactionalEmail.md)
- [ElasticEmail::Object::TransactionalEmailRecipients](docs/TransactionalEmailRecipients.md)
- [ElasticEmail::Object::VerificationFile](docs/VerificationFile.md)
- [ElasticEmail::Object::VerificationFileApi5Envelope](docs/VerificationFileApi5Envelope.md)
- [ElasticEmail::Object::VerificationFileDownload](docs/VerificationFileDownload.md)
- [ElasticEmail::Object::VerificationFileDownloadApi5Envelope](docs/VerificationFileDownloadApi5Envelope.md)
- [ElasticEmail::Object::VerificationFileListApi5Envelope](docs/VerificationFileListApi5Envelope.md)
- [ElasticEmail::Object::VerificationFileStart](docs/VerificationFileStart.md)
- [ElasticEmail::Object::VerificationFileStartApi5Envelope](docs/VerificationFileStartApi5Envelope.md)
- [ElasticEmail::Object::VerificationFileState](docs/VerificationFileState.md)
- [ElasticEmail::Object::VerificationFileUpload](docs/VerificationFileUpload.md)
- [ElasticEmail::Object::WebhookChanges](docs/WebhookChanges.md)
- [ElasticEmail::Object::WebhookDelivery](docs/WebhookDelivery.md)
- [ElasticEmail::Object::WebhookDetails](docs/WebhookDetails.md)
- [ElasticEmail::Object::WebhookDetailsApi5Envelope](docs/WebhookDetailsApi5Envelope.md)
- [ElasticEmail::Object::WebhookDetailsListApi5Envelope](docs/WebhookDetailsListApi5Envelope.md)
- [ElasticEmail::Object::WebhookEventChanges](docs/WebhookEventChanges.md)
- [ElasticEmail::Object::WebhookEvents](docs/WebhookEvents.md)
- [ElasticEmail::Object::WebhookEventsToAdd](docs/WebhookEventsToAdd.md)
- [ElasticEmail::Object::WebhookToAdd](docs/WebhookToAdd.md)

</details>
<!-- END GENERATED:models -->

## Tests

The `t/` directory has a test file for every API class and model. With the dependencies installed, run:

```bash
prove -Ilib t
```

## Versioning

<!-- BEGIN GENERATED:versioning -->
The SDK follows the Elastic Email API v5. Versions and release notes are listed in [GitHub Releases](https://github.com/ElasticEmail/elasticemail-perl/releases).

<details>
<summary>Build details</summary>

- API version: 5.0.0
- SDK version: 5.0.0
- Generator version: 7.27.0
- Build package: `org.openapitools.codegen.languages.PerlClientCodegen`

</details>
<!-- END GENERATED:versioning -->

## Contributing

<!-- BEGIN GENERATED:contributing -->
Contributions are welcome! Most of this SDK is generated from the Elastic Email OpenAPI specification, so please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

- 🐛 [Report a bug](https://github.com/ElasticEmail/elasticemail-perl/issues/new?template=bug_report.md)
- 💡 [Request a feature](https://github.com/ElasticEmail/elasticemail-perl/issues/new?template=feature_request.md)
- 🔒 [Report a security issue](SECURITY.md)

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).
<!-- END GENERATED:contributing -->

## Support

<!-- BEGIN GENERATED:support -->
> [!IMPORTANT]
> The fastest way to get help is the **chat widget on [elasticemail.com](https://elasticemail.com)**. Our support team can help with your account, sending, deliverability and API questions.

- 💬 [Chat with support on elasticemail.com](https://elasticemail.com) (preferred)
- 📚 [API documentation](https://docs.elasticemail.com/docs/api-reference/v5)
- 🧪 [Examples repository](https://github.com/ElasticEmail/elasticemail-examples)
- 🐛 [GitHub issues](https://github.com/ElasticEmail/elasticemail-perl/issues), for bugs in this SDK only
<!-- END GENERATED:support -->

## License

<!-- BEGIN GENERATED:license -->
Released under the [MIT License](LICENSE). Copyright © 2021–2026 Elastic Email.
<!-- END GENERATED:license -->
