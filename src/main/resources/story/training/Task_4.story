Scenario: Navigate to the website homepage
When run Homepage story
When I COMPARE_AGAINST baseline with name `loginPage` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE	|
|5		|
