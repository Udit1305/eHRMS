*** Settings ***
Library                 Selenium2Library
Library         Dialogs
Library         Collections


*** Variables ***
${URL}                                      https://sarabhai-coe.mapit.gov.in/eHRMS_Test/Main/
${Browser}                                  Chrome
${User_Name}                                headclerk2803@yopmail.com
${Password}                                 Mapit@123
${Dashboard_Name}                           css:.breadcrumb-elements
${First_Name}                               xpath:(//*[@name="firstname"])
${DOB}                                      xpath:(//input[@placeholder="DOB"])
${Mobile_Number}                            xpath:(//*[@name="mobile"])
${Official_Email}                           xpath:(//*[@name="OfficialEmail_Id"])
${Password_Field}                           xpath:(//*[@class='swal2-input'])
${Success_Message}                          swal2-content
${First_Appointment_Tab}                    xpath:(//*[normalize-space()='First Appointment (At the time of joining)'])
${Submit}                                   xpath:(//button[@type='button'][normalize-space()='Submit'])


*** Keywords ***
Open the browser with the eHRMS url
    open browser   ${URL}   ${Browser}
    Maximize Browser Window

Close the Browser Session
    close browser

Login with Operator's Credential
    [Arguments]                 ${element}
    Click Button                Login
    Click Link                  Login With Username
    input text                  id:username             ${User_Name}
    input password              id:password             ${Password}
    ${Captcha}=                 get value from user     Enter Captcha
    input text                  id:captcha              ${Captcha}
    Click Button                Login
    Sleep                       10s
    Element Text Should Be      ${element}              Employee Dashboard

Click on Pre Enrollment >> Onboard Employee
    click link                  Pre Enrollment
    sleep                       5s
    click link                  Onboard Employee
    sleep                       10s

Click on "Add New Employee Without Treasury Code" button
    Click Button     Add New Employee Without Treasury Code
    Sleep    18s

Fill the data into Mandatory fields on Personal Details tab
    Input Text                  ${First_Name}           TestFirstName1239
    Input Text                  ${DOB}                  13051991
    Input Text                  ${Mobile_Number}        9911974979
    Input Text                  ${Official_Email}       TestFirstName1239@yopmail.com
    Click Button                Save
    Sleep                       2s
    Input Text                  ${Password_Field}       ${Password}
    Click Button                ${Submit}
    Sleep                       2s

Validate Success Message
    [Arguments]                 ${element}
    Element Text Should Be      ${element}              Employee basic detail saved successfully!
    Click Button                Ok
    Sleep                       15s

Fill the data into Mandatory fields on First Appointment tab
    #Click Element   ${First_Appointment_Tab}
    Click Link                  First Appointment
    Sleep                       15s
