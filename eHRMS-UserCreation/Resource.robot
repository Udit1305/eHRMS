*** Settings ***
Library                 Selenium2Library

*** Variables ***
${URL}                                      https://sarabhai-coe.mapit.gov.in/eHRMS_Test/main/Home/Index
${Browser}                                  Chrome
${Dashboard_Name}                           css:.breadcrumb-elements
${Panel_Name}                               css:.col-lg-6
${UserCreationLink}                         xpath:(//a[@href="/eHRMS_test/main/Administration/Administration/UserCreation"])
${UserRole}                                 xpath:(//*[@type="button" and @class="dropdown-toggle ng-binding ng-scope btn btn-default"])
${Approver_Chkbox}                          xpath:(//span[normalize-space()='Approver'])
${Employee_Chkbox}                          xpath:(//span[normalize-space()='Employee'])
${EstablishmentInchargeClerk_Chkbox}        xpath:(//span[normalize-space()='Establishment Incharge clerk'])
${EstablishmentInchargeOfficer_Chkbox}      xpath:(//span[normalize-space()='Establishment incharge officer'])
#${Department_Id}                            number:33
#${SubDepartment_Id}                         number:901
${Popup_Window}                             xpath:(//*[@class="swal2-popup swal2-modal swal2-show"])
${Success_Message}                          xpath:(//*[@class="swal2-content" and @style="display: block;"])
${Popup_OK_Button}                          xpath:(//*[@type = "button" and @class="swal2-confirm swal2-styled"])

#css:#HolidayModal > div > div > div.modal-header > button
#xpath:./html/body/div[1]/div[5]/div/div/div/main/div[3]/div/div/div[1]/button


*** Keywords ***
Open the browser with the eHRMS url
    open browser   ${URL}   ${Browser}
    Maximize Browser Window

Close the Browser Session
    close browser