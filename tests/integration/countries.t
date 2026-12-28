#!/usr/bin/perl -w

use ProductOpener::PerlStandards;

use Test2::V0;
use ProductOpener::APITest qw/execute_api_tests wait_application_ready/;

wait_application_ready(__FILE__);

my $tests_ref = [
	{
		test_case => 'list-countries-world',
		path => '/cgi/countries.pl',
		expected_type => "json",
	},
	{
		test_case => 'list-countries-french',
		subdomain => 'fr',
		path => '/cgi/countries.pl',
		expected_type => "json",
	},
	{
		test_case => 'list-countries-filtered-fr',
		path => '/cgi/countries.pl?term=FR',
		expected_type => "json",
	},
	{
		test_case => 'list-countries-filtered-finland',
		path => '/cgi/countries.pl?term=Finland',
		expected_type => "json",
	},
	{
		# whitespace around the term is ignored
		test_case => 'list-countries-filtered-leading-space',
		path => '/cgi/countries.pl?term=%20Finland',
		expected_type => "json",
	},
	{
		test_case => 'list-countries-filtered-trailing-space',
		path => '/cgi/countries.pl?term=Finland%20',
		expected_type => "json",
	},
	{
		test_case => 'list-countries-filtered-surrounding-spaces',
		path => '/cgi/countries.pl?term=%20Finland%20',
		expected_type => "json",
	},
	{
		# whitespace inside the term is kept
		test_case => 'list-countries-filtered-inner-space',
		path => '/cgi/countries.pl?term=%20United%20States%20',
		expected_type => "json",
	},
	{
		# an empty term returns all countries
		test_case => 'list-countries-empty-term',
		path => '/cgi/countries.pl?term=',
		expected_type => "json",
	},
	{
		# a term with only whitespace is treated as an empty term
		test_case => 'list-countries-spaces-only',
		path => '/cgi/countries.pl?term=%20%20',
		expected_type => "json",
	},
];

execute_api_tests(__FILE__, $tests_ref);

done_testing();
