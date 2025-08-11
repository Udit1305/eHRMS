*** Settings ***
Documentation   Onboard Employees
Test Setup      Open the browser with the eHRMS url
#Test Teardown   Close the Browser Session
Resource        Resource.robot

*** Test Cases ***
Onboard Employees
    Login with Operator's Credential                    ${Dashboard_Name}
    Click on Pre Enrollment >> Onboard Employee
    Click on "Add New Employee Without Treasury Code" button
    Fill the data into Mandatory fields on Personal Details tab
    Validate Success Message                            ${Success_Message}
    Fill the data into Mandatory fields on First Appointment tab
