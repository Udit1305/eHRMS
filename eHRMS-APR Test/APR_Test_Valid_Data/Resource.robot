*** Settings ***
Library                         SeleniumLibrary

*** Variables ***
${URL}                          https://sarabhai-coe.mapit.gov.in/eHRMS_Test/main/Home/Index
${Browser}                      Chrome
${Employee_Dashboard}           css:.breadcrumb-elements
${Records_element}              xpath:(//tbody[@ng-repeat="x in APRdetailslist"])
#css:#HolidayModal > div > div > div.modal-header > button
#xpath:./html/body/div[1]/div[5]/div/div/div/main/div[3]/div/div/div[1]/button


*** Keywords ***
Open the browser with the eHRMS url
    open browser   ${URL}   ${Browser}
    Maximize Browser Window

Close the Browser Session
    close browser