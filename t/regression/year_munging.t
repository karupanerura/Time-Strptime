use strict;
use warnings;

use Time::Strptime::Format;
use Test::More;

# Time::Local's timegm() treats a year in the range 0-99 (i.e. 1900-1999 minus 1900)
# as within 50 years of the current year, so e.g. 1950 used to be parsed as 2050.
my $format = Time::Strptime::Format->new('%Y-%m-%d %H:%M:%S', { time_zone => 'GMT' });
for my $case (
    ['1900-01-01 00:00:00' => -2208988800],
    ['1950-01-01 00:00:00' => -631152000],
    ['1970-01-01 00:00:00' => 0],
    ['1999-12-31 23:59:59' => 946684799],
) {
    my ($text, $expected) = @$case;
    my ($epoch, $offset) = $format->parse($text);
    is $epoch,  $expected, "$text: epoch";
    is $offset, 0,         "$text: offset";
}

done_testing;
