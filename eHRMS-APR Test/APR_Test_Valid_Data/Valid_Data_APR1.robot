*** Settings ***
Library         SeleniumLibrary
Library         Dialogs
Library         Collections
Library         OperatingSystem
Library         DataDriver      file=resources/APR-Data1.csv
Documentation   Verify APR Functionality
Test Template   Fill the APR form and submit
Test Setup      Open the browser with the eHRMS url
#Test Teardown   Close the Browser Session
Resource        Resource.robot


*** Test Cases ***
Fill the login Form by providing username ${User_Name} and password ${Password}, go to Annual Property Return Panel and fill the form by selecting State Name ${State Name}, Property Address ${Property_Address}, Property Type ${Property_Type}, Land in square feet ${Land_in_square_feet}, Current Value ${Current_Value}, Type Of Ownership ${Type_Of_Ownership}, Name of land owner ${Name_of_land_owner}, Relationship with the land owner ${Relationship_with_the_land_owner}, Other ${Other}, Type Of Purchase ${Type_Of_Purchase}, Vendor Name ${Vendor_Name}, Annual Income ${Annual Income}, Accusation ${Accusation}

*** Keywords ***
Fill the APR form and submit
    [arguments]     ${User_Name}		${Password}		${State Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership}		${Name_of_land_owner}		${Relationship_with_the_land_owner}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}
    Fill the login Form     ${User_Name}        ${Password}
    Wait until it checks and allows to login    ${Employee_Dashboard}
    Go to Module >> Annual Property Return (APR) Panel
    Verify APR Form Fields
    Fill the APR form		${State Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership}		${Name_of_land_owner}		${Relationship_with_the_land_owner}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}
#    click on save button to submit the form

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
    sleep   3s
Verify APR Form Fields
    element should be visible		StateId
    element should be visible		PropertyAddress
    element should be visible		AreaType
    element should be visible		Area
    element should be visible		CurrentValue
    element should be visible		ddlonedtype
    element should be visible		Owner
    ${Relationship_Types}=          get webelements          ddlonedtype
    ${Relationship_Type_Other}=    get text    xpath:(//select[@id="ddlonedtype"]/option[normalize-space()='Other/अन्य'])
    FOR     ${Relationship_Type}    IN      @{Relationship_Types}
        ${Relationship_Type_text}=      get text    ${Relationship_Type}
        click element   ddlonedtype
        click element   ${Relationship_Type}
        IF      '${Relationship_Type_text}' != '${Relationship_Type_Other}'
            element should not be visible       Relationship_Id
        Else
            element should be visible       Relationship_Id
            ${Relationship_with_the_land_owner1}=   get text    xpath:(//select[@id="Relationship_Id"]/option[normalize-space()='Other'])
            ${Relationship_Ids}=           get webelements          Relationship_Id
             FOR     ${Relationship_Id}      IN      @{Relationship_Ids}
                ${Relationship_Id_text}=      get text    ${Relationship_Id}
                click element   Relationship_Id
                click element   ${Relationship_Id}
                IF      '${Relationship_Id_text}' == '${Relationship_with_the_land_owner1}'
                    element should be visible       OtherRelation
                Else
                    element should not be visible   OtherRelation
                END
             END
        END
    END
    element should be visible		Relationship_Id
    element should be visible		OtherRelation
    element should be visible		ddlpurchasetype
    element should be visible		//*[@ng-model='APR.PurchaseDate']
    element should be visible		VendorName
    element should be visible		AnnualEarnings
    element should be visible		Conviction
    element should be visible		FileofPage


Fill the APR form
    [arguments]     ${State Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership}		${Name_of_land_owner}		${Relationship_with_the_land_owner1}		${Relationship_with_the_land_owner2}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}
    select from list by value       StateId                 ${State Name}
    input text                      PropertyAddress         ${Property_Address}
    select from list by value       AreaType                ${Property_Type}
    input text                      Area                    ${Land_in_square_feet}
    input text                      CurrentValue            ${Current_Value}
    select from list by value       ddlonedtype             ${Type_Of_Ownership}
    input text                      Owner                   ${Name_of_land_owner}
    select from list by value       Relationship_Id         ${Relationship_with_the_land_owner2}
    select from list by value       ddlpurchasetype         ${Type_Of_Purchase}
    Execute Manual Step             Select Date Manually.
    input text                      VendorName              ${Vendor_Name}
    input text                      AnnualEarnings          ${Annual Income}
    input text                      Conviction              ${Accusation}
#    click element                   FileofPage
#    Directory Should Exist          D:\Map_IT\eHRMS
#    File Should Exist               ${File_Name}
#    touch                           D:\Map_IT\eHRMS\${File_Name}
#click on save button to submit the form
#    click button                    Save
