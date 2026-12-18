use Data::Dumper;
use ElasticEmail::EmailsApi;
use ElasticEmail::Object::BulkEmail;
use ElasticEmail::Object::BulkEmailRecipient;
use ElasticEmail::Object::EmailContent;
use ElasticEmail::Object::EmailBodyPart;
my $api_key = $ENV{ELASTICEMAIL_API_KEY} or die "Set the ELASTICEMAIL_API_KEY environment variable\n";
my $api_instance = ElasticEmail::EmailsApi->new(

    # Configure API key authorization: apikey
    api_key => {'X-Auth-Token' => $api_key},
    # uncomment below to setup prefix (e.g. Bearer) for API key, if needed
    #api_key_prefix => {'X-Auth-Token' => 'Bearer'},
);

my $bulk_email = ElasticEmail::Object::BulkEmail->new(); # BulkEmail | Email data
my $recipient = ElasticEmail::Object::BulkEmailRecipient->new();
$recipient->email('test@domain.com');

my $content = ElasticEmail::Object::EmailContent->new();

my $html_body = ElasticEmail::Object::EmailBodyPart->new();
$html_body->content_type('Html');
$html_body->content('<strong>body content</strong>');

my $text_body = ElasticEmail::Object::EmailBodyPart->new();
$text_body->content_type('PlainText');
$text_body->content('body content');

$content->body([$html_body, $text_body]);

$content->reply_to('test@domain.com');
$content->from('test@domain.com');
$content->subject('template subject');
$content->template_name('template name');


$bulk_email->recipients([$recipient]);
$bulk_email->content($content);

# One new key per send (a UUID v4); reuse it only to retry this same send with the same message.
open my $urandom, '<:raw', '/dev/urandom' or die "Cannot read /dev/urandom: $!\n";
read($urandom, my $random_bytes, 16) == 16 or die "Cannot read /dev/urandom\n";
close $urandom;
my @uuid_bytes = unpack 'C16', $random_bytes;
$uuid_bytes[6] = ($uuid_bytes[6] & 0x0f) | 0x40;
$uuid_bytes[8] = ($uuid_bytes[8] & 0x3f) | 0x80;
my $idempotency_key = sprintf '%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x', @uuid_bytes;

eval {
    my $result = $api_instance->emails_post(bulk_email => $bulk_email, idempotency_key => $idempotency_key);
    printf "TransactionID: %s  Idempotency-Key: %s\n", $result->data->transaction_id, $idempotency_key;
};
if ($@) {
    warn "Exception when calling EmailsApi->emails_post: $@\n";
}