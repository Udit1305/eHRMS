*** Settings ***
Library         Selenium2Library
Library         Dialogs
Library         Collections
#Library         DataDriver      file=OfficeAdmin_Data/Resource.csv
Documentation   Onboard Employee
Test Setup      Open the browser with the eHRMS url
#Test Template   Assign Role Mapping to Departments
Test Teardown   Close the Browser Session
Resource        Resource.robot

*** Test Cases ***
Validate Onboarding Process of Employee
    Login with Operator Credentials     ${User_Name}        ${Password}
    Wait until it checks and allows to login   ${Dashboard_Name}
    Go to Pre Enrollment >> Onboard Employee Panel   ${Panel_Name}
    Assign Roles to Department      ${Department_Id}        ${SubDepartment_Id}

*** Keywords ***
