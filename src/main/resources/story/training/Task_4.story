Scenario: Navigate to the website homepage
When run Homepage story
When I COMPARE_AGAINST baseline with name `loginPage` ACCEPTABLE_DIFF_PERCENTAGE == 5

add a visual check of the entire page (before entering the credentials) with the parameter ACCEPTABLE_DIFF_PERCENTAGE == 5.



Scenario: Log in as a User

Scenario: Log in as a Good User
When I fill ${swagGoodUserName} and ${swagPassword} in registration form
Then the page with the URL 'https://www.saucedemo.com/inventory.html' is loaded
Then number of elements found by `xpath(//div[@class='inventory_item_description'])` is equal to `6`
When I take screenshot

















Scenario: Navigate to the website homepage
When run Homepage story
Scenario: Log in as a locked_out_user
When I fill ${swagLockedUserName} and ${swagPassword} in registration form
Then the page with the URL 'https://www.saucedemo.com/inventory.html' is loaded
Then number of elements found by `xpath(//div[@class='inventory_item_description'])` is equal to `6`
When I take screenshot



Scenario: Navigate to the website homepage
When run Homepage story
Scenario: Log in as a problem_user
When I fill ${swagBrokenUserName} and ${swagPassword} in registration form
Then the page with the URL 'https://www.saucedemo.com/inventory.html' is loaded
Then number of elements found by `xpath(//div[@class='inventory_item_description'])` is equal to `6`
When I take screenshot


Scenario: Navigate to the website homepage
When run Homepage story
Scenario: Log in as a performance_glitch_user
When I fill ${swagSlowUserName} and ${swagPassword} in registration form
Then the page with the URL 'https://www.saucedemo.com/inventory.html' is loaded
Then number of elements found by `xpath(//div[@class='inventory_item_description'])` is equal to `6`
When I take screenshot
