use strict;
use warnings;
use Test::More;

use Time::Strptime::Format;

my $format = Time::Strptime::Format->new('%d-%m-%y %H:%M', { time_zone => 'UTC' });

# Same rule as POSIX/glibc strptime(3): 69-99 => 1969-1999, 00-68 => 2000-2068
my @cases = (
    ['01-01-70 00:00' => 0,          '70 is 1970'],
    ['31-12-99 23:59' => 946684740,  '99 is 1999'],
    ['01-01-00 00:00' => 946684800,  '00 is 2000'],
    ['13-12-26 12:34' => 1797165240, '26 is 2026'],
    ['31-12-68 00:00' => 3124137600, '68 is 2068'],
    ['01-01-69 00:00' => -31536000,  '69 is 1969'],
);

for my $case (@cases) {
    my ($text, $epoch, $name) = @$case;
    my ($got_epoch, $got_offset) = $format->parse($text);
    is $got_epoch,  $epoch, "$name: epoch";
    is $got_offset, 0,      "$name: offset";
}

eval { $format->parse('01-01-2026 00:00') };
like $@, qr/cannot parse datetime/, 'four digit year does not match %y';

done_testing;
