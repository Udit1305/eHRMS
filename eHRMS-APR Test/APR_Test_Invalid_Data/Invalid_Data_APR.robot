*** Settings ***
Library         SeleniumLibrary
Library         Dialogs
Library         Collections
Library         OperatingSystem
Library         DataDriver      file=resources/APR-InvalidData.csv
Documentation   Verify APR Functionality
Test Template   Fill the APR form and verify errors
Test Setup      Open the browser with the eHRMS url
Test Teardown   Close the Browser Session
Resource        Resource.robot


*** Test Cases ***
Fill the login Form by providing username ${User_Name} and password ${Password}, go to Annual Property Return Panel and fill the form by selecting State Name ${State Name}, Property Address ${Property_Address}, Property Type ${Property_Type}, Land in square feet ${Land_in_square_feet}, Current Value ${Current_Value}, Type Of Ownership ${Type_Of_Ownership}, Name of land owner ${Name_of_land_owner}, Relationship with the land owner ${Relationship_with_the_land_owner}, Other ${Other}, Type Of Purchase ${Type_Of_Purchase}, Vendor Name ${Vendor_Name}, Annual Income ${Annual Income}, Accusation ${Accusation}

*** Keywords ***
Fill the APR form and verify errors
    [arguments]     ${User_Name}		${Password}		${State Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership1}		${Type_Of_Ownership2}		${Name_of_land_owner}		${Relationship_with_the_land_owner}     ${Other}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}
    Fill the login Form     ${User_Name}        ${Password}
    Wait until it checks and allows to login    ${Employee_Dashboard}
    Go to Module >> Annual Property Return (APR) Panel
    Fill the APR form		${Current Salary}   ${Basic Salary}   ${APR Fill}   ${State Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership1}		${Type_Of_Ownership2}		${Name_of_land_owner}		${Relationship_with_the_land_owner}     ${Other}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}

Fill the login Form
    [arguments]     ${User_Name}        ${Password}
    Click Button    Login
    Click Link      Login With Username
    input text      id:username     ${User_Name}
    input password  id:password     ${Password}
#    Execute Manual Step    Please complete the CAPTCHA portion of the form.
    ${Captcha}=     get value from user   Enter Captcha
    input text      id=captcha   ${Captcha}

Wait until it checks and allows to login
    [arguments]     ${element}
    Click Button     Login
    Sleep   10s
    Element Text Should Be      ${element}     Employee Dashboard

Go to Module >> Annual Property Return (APR) Panel
    click link      Module
    sleep   3s
    click link      Annual Property Return (APR)
    sleep   10s

Fill the APR form
    [arguments]     ${Current Salary}   ${Basic Salary}   ${APR Fill}   ${State Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership1}		${Type_Of_Ownership2}		${Name_of_land_owner}		${Relationship_with_the_land_owner}		${Other}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}
    Input Text                      CurrentSalary                   ${Current Salary}                       #Provide Current Salary
    Element Text Should Be          ${Validation_CurrentSalary1}    Maximum 9 Characters Allowed
    Clear Element Text              CurrentSalary
    Element Text Should Be          ${Validation_CurrentSalary2}    Required! Maximum 9 Characters Allowed
    Input Text                      BasicSalary                     ${Current Salary}                       #Provide Current Salary
    Element Text Should Be          ${Validation_BasicSalary1}      Minmum 3 & Maximum 9 Characters Allowed
    Clear Element Text              BasicSalary
    Element Text Should Be          ${Validation_BasicSalary2}      Required! Minmum 3 & Maximum 9 Characters Allowed
    Select Checkbox                 APRFill                         ${APR Fill}
    Wait Until Element Is Visible   StateId
    select from list by value       StateId                         ${State Name}
    Select From List By Index       StateId                         0                                       #Select "State Name राज्य का नाम*" as "Choose"
    sleep   1s
    element text should be          ${Validation_State}             State is Required!
    select from list by value       DistrictId                      ${District Name}
    sleep   1s
    Select From List By Index       DistrictId                      0                                       #Select "District Name जिला का नाम*" as "Choose"
    sleep   1s
    element text should be          ${Validation_District}          District is Required!
    select from list by value       DistrictId                      ${Block Name}
    sleep   1s
    select from list by value       BlockId                         ${Block Name}
    sleep   1s
    Select From List By Index       BlockId                         0                                       #Select "Block Name ब्लॉक का नाम*" as "Choose"
    sleep   1s
    element text should be          ${Validation_Block}             Block is Required!
    select from list by value       BlockId                         ${Block Name}
    sleep   1s
    input text                      PropertyAddress                 ${Property_Address}
    Clear Element Text              PropertyAddress
    sleep   1s
    element text should be          ${Validation_PrptAddr}          Property Address is Required!
    select from list by value       AreaType                        ${Property_Type}                        #Select "Property Type संपत्ति का प्रकार*" as "Residential"
    Select From List By Index       AreaType                        0                                       #Select "Property Type संपत्ति का प्रकार*" as "संपत्ति का प्रकार चयन करें"
    sleep   1s
    element text should be          ${Validation_PrptTyp}           Area Type is Required!
    input text                      Area                            ${Land_in_square_feet}
    Clear Element Text              Area
    sleep   1s
    element text should be          ${Validation_Area}              Land in square feet is Required!
    input text                      CurrentValue                    ${Current_Value}
    Clear Element Text              CurrentValue
    sleep   1s
    element text should be          ${Validation_CurValue}          Current Value is Required!
    select from list by value       ddlonedtype                     ${Type_Of_Ownership1}                   #Select "Type Of Ownership स्वामित्व का प्रकार*" as "Self/स्वयं"
    Select From List By Index       ddlonedtype                     0                                       #Select "Type Of Ownership स्वामित्व का प्रकार* as "स्वामित्व का प्रकार" चयन करें"
    sleep   1s
    element text should be          ${Validation_OwnedType}         Owned Type is Required!
    select from list by value       ddlonedtype                     ${Type_Of_Ownership2}                   #Select "Type Of Ownership स्वामित्व का प्रकार*" as "Other/अन्य"
    Select From List By Index       ddlonedtype                     0                                       #Select "Type Of Ownership स्वामित्व का प्रकार*" as "स्वामित्व का प्रकार चयन करें"
    sleep   1s
    element text should be          ${Validation_OwnedType}         Owned Type is Required!
    input text                      Owner                           ${Name_of_land_owner}
    Clear Element Text              Owner
    sleep   1s
    element text should be          ${Validation_Owner}             Name of land owner is Required!
    select from list by value       Relationship_Id                 ${Relationship_with_the_land_owner}    #Select "Relationship with the land owner भूमि मालिक के साथ रिश्ता*" as "Other"
    Select From List By Index       Relationship_Id                 0                                      #Select "Relationship with the land owner भूमि मालिक के साथ रिश्ता*" as "Select"
    sleep   1s
    element text should be          ${Validation_Relationship}      Relationship is Required!
    select from list by value       Relationship_Id                 ${Relationship_with_the_land_owner}    #Select "Relationship with the land owner भूमि मालिक के साथ रिश्ता*" as "Other"
    input text                      OtherRelation                   ${Other}
    Clear Element Text              OtherRelation
    sleep   1s
    element text should be          ${Validation_Other}             Other Relation is Required!
    select from list by value       ddlpurchasetype                 ${Type_Of_Purchase}
    Select From List By Index       ddlpurchasetype                 0
#    element text should be          ${Validation_State}            State is Required!
    Execute Manual Step             Select Date Manually.
    clear element text              PurchaseDate
    sleep   1s
    element text should be          ${Validation_PurchaseDate}      Purchase Date is required!
    input text                      VendorName                      ${Vendor_Name}
    Clear Element Text              VendorName
    sleep   1s
    element text should be          ${Validation_VendorName}        Vendor Name is required!
    input text                      AnnualEarnings                  ${Annual Income}
    Clear Element Text              AnnualEarnings
    sleep   1s
    element text should be          ${Validation_AnnEarn}           Required! Maximum 11 Characters Allowed
    input text                      Conviction                      ${Accusation}
    Clear Element Text              Conviction
    Element Should Not Be Visible   ${Validation_Accusation}