*** Settings ***
Library         SeleniumLibrary
Library         Dialogs
Library         Collections
Library         OperatingSystem
Library         DataDriver      file=resources/APR-Data.csv
Documentation   Verify APR Functionality
Test Template   Fill the APR form and submit
Test Setup      Open the browser with the eHRMS url
Test Teardown   Close the Browser Session
Resource        Resource.robot


*** Test Cases ***
Fill the login Form by providing username ${User_Name} and password ${Password}, go to Annual Property Return Panel and fill the form by selecting State Name ${State_Name}, Property Address ${Property_Address}, Property Type ${Property_Type}, Land in square feet ${Land_in_square_feet}, Current Value ${Current_Value}, Type Of Ownership ${Type_Of_Ownership}, Name of land owner ${Name_of_land_owner}, Relationship with the land owner ${Relationship_with_the_land_owner}, Other ${Other}, Type Of Purchase ${Type_Of_Purchase}, Vendor Name ${Vendor_Name}, Annual Income ${Annual Income}, Accusation ${Accusation} and select the file ${File_Name}

*** Keywords ***
Fill the APR form and submit
    [arguments]     ${User_Name}		${Password}		${State_Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership}		${Name_of_land_owner}		${Relationship_with_the_land_owner}		${Other}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}       ${File_Name}
    Fill the login Form     ${User_Name}        ${Password}
    Wait until it checks and allows to login    ${Employee_Dashboard}
    Go to Module >> Annual Property Return (APR) Panel
    Fill the APR form		${State_Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership}		${Name_of_land_owner}		${Relationship_with_the_land_owner}		${Other}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}       ${File_Name}
    click on save button to submit the form
    Verify Newly Added record

Fill the login Form
    [arguments]     ${User_Name}        ${Password}
    Sleep           3s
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
    ${Record_Count}=    get element count   ${Records_element}
    log             ${Record_Count}
    ${Index}=       Evaluate    ${Record_Count}+1
    Set Global Variable     ${Index}

Fill the APR form
    [arguments]     ${State_Name}		${Property_Address}		${Property_Type}		${Land_in_square_feet}		${Current_Value}		${Type_Of_Ownership}		${Name_of_land_owner}		${Relationship_with_the_land_owner}		${Other}		${Type_Of_Purchase}		${Vendor_Name}		${Annual Income}		${Accusation}       ${File_Name}
    #StateID values:
    #value="number:35"   ANDAMAN AND NICOBAR ISLANDS        #value="number:28"   ANDHRA PRADESH             #value="number:12"   ARUNACHAL PRADESH
    #value="number:18"   ASSAM                              #value="number:10"   BIHAR                      #value="number:4"    CHANDIGARH
    #value="number:22"   CHHATTISGARH                       #value="number:26"   DADRA AND NAGAR HAVELI     #value="number:25"   DAMAN AND DIU
    #value="number:7"    DELHI                              #value="number:30"   GOA                        #value="number:24"   GUJARAT
    #value="number:6"    HARYANA                            #value="number:2"    HIMACHAL PRADESH           #value="number:1"    JAMMU AND KASHMIR
    #value="number:20"   JHARKHAND                          #value="number:29"   KARNATAKA                  #value="number:32"   KERALA
    #value="number:31"   LAKSHADWEEP                        #value="number:23"   MADHYA PRADESH             #value="number:27"   MAHARASHTRA
    #value="number:14"   MANIPUR                            #value="number:17"   MEGHALAYA                  #value="number:15"   MIZORAM
    #value="number:13"   NAGALAND                           #value="number:21"   ODISHA                     #value="number:34"   PUDUCHERRY
    #value="number:3"    PUNJAB                             #value="number:8"    RAJASTHAN                  #value="number:11"   SIKKIM
    #value="number:33"   TAMIL NADU                         #value="number:36"   TELANGANA                  #value="number:16"   TRIPURA
    #value="number:9"    UTTAR PRADESH                      #value="number:5"    UTTARAKHAND                #value="number:19"   WEST BENGAL
    select from list by value       StateId                 ${State_Name}
    input text                      PropertyAddress         ${Property_Address}
    #Property Types Values: Residential     Commercial
    select from list by value       AreaType                ${Property_Type}
    input text                      Area                    ${Land_in_square_feet}
    input text                      CurrentValue            ${Current_Value}
    #Type Of Ownership Values:
    #Value="True"       Self/स्वयं                            #Value="False"       Other/अन्य
    select from list by value       ddlonedtype             ${Type_Of_Ownership}
    input text                      Owner                   ${Name_of_land_owner}
    #Relationship with the land owner Values
    #value="1"          Father                              #value="2"           Mother                     #value="3"          Brother
    #value="4"          Sister                              #value="5"           Son                        #value="6"          Daughter
    #value="7"          Spouse                              #value="8"           Other                      #value="9"          Grand son
    #value="10"         Husband                             #value="11"          Wife
    select from list by value       Relationship_Id         ${Relationship_with_the_land_owner}
    IF      '${Relationship_with_the_land_owner}' == '8'
            wait until element is visible   OtherRelation
            input text                      OtherRelation           ${Other}
    END
    #Type Of Purchase values
    #value="Purchased"  Bought/खरीदा                         #value="Patta"       Lease/पट्टा                  #value="Mortgage"   Mortgage/बंधक
    #value="Heritage"   Heritage/विरासत                      #value="Donation"    Donation/दान                #value="Other"      Other/अन्य
    select from list by value       ddlpurchasetype         ${Type_Of_Purchase}
    Execute Manual Step             Select Date Manually.
    input text                      VendorName              ${Vendor_Name}
    input text                      AnnualEarnings          ${Annual Income}
    input text                      Conviction              ${Accusation}
    sleep                           3s
    Directory Should Exist          D:\Map_IT/eHRMS
    File Should Exist               D:\Map_IT/eHRMS/${File_Name}
    choose file                     FileofPage              D:/Map_IT/eHRMS/${File_Name}

click on save button to submit the form
    click button                    Save
    wait until element is visible   css:.swal2-popup
    element text should be          xpath:(//*[@class='swal2-title'])   Success
    element text should be          xpath:(//*[@class='swal2-content'])   Annual Property Return Detail Added successfully!
    Click button                    Ok
    Sleep                           3s

Verify newly added record
    ${Record_Count}=    get element count   ${Records_element}
    IF  ${Record_Count} == ${Index}
         Pass Execution     Record added successfully.
    END

