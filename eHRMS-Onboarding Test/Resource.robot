*** Settings ***
Library                 SeleniumLibrary

*** Variables ***
${URL}                                      https://sarabhai-coe.mapit.gov.in/eHRMS_Test/main/Home/Index
${Browser}                                  Chrome
${User_Name}                                herd.dehuliya@yopmail.com
${Password}                                 Mapit@123
${Dashboard_Name}                           css:.breadcrumb-elements
${Panel_Name}                               css:.col-lg-6
${Approver_Chkbox}                          (//span[normalize-space()='Approver'])
${Employee_Chkbox}                          (//span[normalize-space()='Employee'])
${EstablishmentInchargeClerk_Chkbox}        (//span[normalize-space()='Establishment Incharge clerk'])
${EstablishmentInchargeOfficer_Chkbox}      (//span[normalize-space()='Establishment incharge officer'])
${OfficeAdmin_Chkbox}                       (//span[normalize-space()='Office Admin'])
#${Department_Id}                            number:33
#${SubDepartment_Id}                         number:901
${Popup_Window}                             xpath:(//*[@class="swal2-popup swal2-modal swal2-show"])
${Success_Message}                          xpath:(//*[@class="swal2-content"])
${Popup_OK_Button}                          xpath:(//*[@class="swal2-confirm swal2-styled"])

#css:#HolidayModal > div > div > div.modal-header > button
#xpath:./html/body/div[1]/div[5]/div/div/div/main/div[3]/div/div/div[1]/button


*** Keywords ***
Open the browser with the eHRMS url
    open browser   ${URL}   ${Browser}

Close the Browser Session
    close browser