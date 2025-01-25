Scenario: Navigate to the website homepage
When run Homepage story
When I COMPARE_AGAINST baseline with name `loginPage` ignoring:
|ACCEPTABLE_DIFF_PERCENTAGE	|
|5		|

Scenario: Log in as a Good User
When I fill ${swagBrokenUserName} and ${swagPassword} in registration form
Then the page with the URL 'https://www.saucedemo.com/inventory.html' is loaded
Then number of elements found by `xpath(//div[@class='inventory_item_description'])` is equal to `6`
When I take screenshot
When I ${baselineAction_COMP} baseline with name `homepage2` ignoring:
|ELEMENT                                   |ACCEPTABLE_DIFF_PERCENTAGE	|
|By.xpath(//*[@class='inventory_item_img'])|10		                    |
