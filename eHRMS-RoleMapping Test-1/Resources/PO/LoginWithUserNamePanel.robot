*** Settings ***
Library     SeleniumLibrary
Library     Dialogs

*** Variables ***
${loginPanelName}                           xpath:(//div[@class="option-title bg-green "])
${userNameId}                               username
${passwordId}                               password
${loginButtonId}                              xpath:(//button[normalize-space()="Login"])
${CaptchaID}                                id:captcha


*** Keywords ***
Verify Page loaded
	Page Should Contain Element                 ${loginPanelName}

Provide User Name & Password
	[arguments]             ${userName}    ${password}
	Input User Name into the UserName field     ${userName}
	Input Password into the Password field      ${password}

Fill Captcha and Login on Panel
	Input Captcha
	Click on Login Button

Input User Name into the UserName field
	[arguments]         ${userName}
	input text          ${userNameId}           ${userName}

Input Password into the Password field
	[arguments]         ${password}
    input password      ${passwordId}           ${password}

Input Captcha
	${Captcha}=         Get Value From User     Enter Captcha
    input text          ${CaptchaID}            ${Captcha}

Click on Login Button
	Click Button     ${loginButtonId}