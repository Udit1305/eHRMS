*** Settings ***
Library                 SeleniumLibrary

*** Variables ***
${URL}                      https://sarabhai-coe.mapit.gov.in/eHRMS_Test/Main/
${Browser}                  Chrome
${User_Name}                Mapit_Root_Admin
${Password}                 Mapit@123
&{DepartmentHierarchy}      Department_Id= "number:24"   SubDepartment_Id= "number:617"   OfficeLevel_Id= "number:3"   DistrictRegionOrblock_Id= ${EMPTY}



#css:#HolidayModal > div > div > div.modal-header > button
#xpath:./html/body/div[1]/div[5]/div/div/div/main/div[3]/div/div/div[1]/button


*** Keywords ***
Open the Browser and navigate to Login Panel
    open browser   about:blank   ${Browser}
    Maximize Browser Window

Close the Browser Session
    close browser

