*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${welcomeMessage}                           css:.block-title
${welcomeMessageText}                       Welcome to eHRMS
${loginOption}                              xpath:(//button[@class="btn btn-warning btn-job"])
${loginWithUserName}                        /eHRMS_test/main/Auth/Login

*** Keywords ***
Navigate to eHRMS Home page
	Go To    ${URL}

Verify Page loaded
	Page Should Contain Element    ${welcomeMessage}
	Element Text Should Be    ${welcomeMessage}    ${welcomeMessageText}

Click on Login Option
	Click Button    ${loginOption}

Select Login Option: Login With User Name
	Click Link    ${loginWithUserName}