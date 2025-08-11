*** Settings ***
Library         Selenium2Library
Library         Dialogs
Library         Collections
Library         DataDriver      file=OfficeAdmin_Data/Resource.csv
Documentation   Provide Role to Departments
Test Setup      Open the browser with the eHRMS url
Test Template   Create User
Test Teardown   Close the Browser Session
Resource        Resource.robot

*** Test Cases ***
Login with Region OfficeAdmin UserName as ${User_Name} Password as ${Password} and create District level user by providing Office ${Office_Level} ${District} ${Office} ${type} ${Role} ${Officer_Name} ${Officer_Designation} ${Email} ${Mobile}

*** Keywords ***
Create User
    [arguments]     ${User_Name}    ${Password}     ${Office_Level}     ${District}     ${Office}   ${type}     ${Role}     ${Officer_Name}     ${Officer_Designation}      ${Email}    ${Mobile}
    Fill the login Form     ${User_Name}        ${Password}
    Wait until it checks and allows to login   ${Dashboard_Name}
    Go to User Creation Panel   ${Panel_Name}
    Create User of Department   ${Office_Level}     ${District}     ${Office}   ${type}     ${Role}     ${Officer_Name}     ${Officer_Designation}      ${Email}    ${Mobile}

Fill the login Form
    [Arguments]     ${User_Name}        ${Password}
    Click Button                    Login
    Click Link                      Login With Username
    input text                      username                ${User_Name}
    input password                  password                ${Password}
#    Execute Manual Step    Please complete the CAPTCHA portion of the form.
    ${Captcha}=     get value from user   Enter Captcha
    input text                      captcha                 ${Captcha}

Wait until it checks and allows to login
    [Arguments]     ${element}
    Click Button                    Login
    Sleep   12s
    Element Text Should Be          ${element}              Office Admin Dashboard

Go to User Creation Panel
    [Arguments]     ${element}
    Wait Until Element Is Enabled   ${UserCreationLink}     5s
    Click Link                      ${UserCreationLink}
    sleep   5s
    Wait Until Element Is Visible   ${element}
    Element Text Should Be          ${element}              USER CREATION
    sleep   5s

Create User of Department
    [Arguments]     ${Office_Level}     ${District}     ${Office}   ${type}     ${Role}     ${Officer_Name}     ${Officer_Designation}      ${Email}    ${Mobile}
    Wait Until Element Is Enabled   OfficeLevelId
    Click Element                   xpath:(//*[@id="OfficeLevelId"]/option[normalize-space()='${Office_Level}'])
    sleep   2s
    Click Element                   xpath:(//*[@id="ddlDynamic"]/option[normalize-space()='${District}'])
    sleep   2s
    Click Element                   xpath:(//*[@id="Office_Id"]/option[normalize-space()='${Office}'])
    sleep   2s
    Click Element                   xpath:(//*[@id="User_Type_Id"]/option[normalize-space()='${type}'])
    sleep   2s
    Click Element                   ${UserRole}
    Click Element                   xpath:(//span[normalize-space()='${Role}'])
    Element Should Be Visible       xpath:(//*[@class="bage ng-binding ng-scope" and normalize-space()='${Role}'])
    Input Text                      NodalOfficerName            ${Officer_Name}
    Input Text                      NodalOfficerDesignation     ${Officer_Designation}
    Input Text                      EmailID                     ${Email}
    Input Text                      MobileNo                    ${Mobile}
    Click Button                    btnSave
    wait until element is visible   ${Popup_Window}             5s
    element text should be          ${Success_Message}          User Created Successfully.
    wait until element is visible   ${Popup_OK_Button}          5s
    sleep   2s
    click button                    ${Popup_OK_Button}
    Sleep   2s
