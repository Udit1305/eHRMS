*** Settings ***
Library                         SeleniumLibrary

*** Variables ***
${URL}                          https://sarabhai-coe.mapit.gov.in/eHRMS_Test/main/Home/Index
${Browser}                      Chrome
${Employee_Dashboard}           css:.breadcrumb-elements
${Validation_CurrentSalary1}    xpath:(//small[normalize-space()='Maximum 9 Characters Allowed'])
${Validation_CurrentSalary2}    xpath:(//div[normalize-space()='Required! Maximum 9 Characters Allowed'])
${Validation_BasicSalary1}      xpath:(//small[normalize-space()='Minmum 3 & Maximum 9 Characters Allowed'])
${Validation_BasicSalary2}      xpath:(//div[normalize-space()='Required! Minmum 3 & Maximum 9 Characters Allowed'])
${Validation_State}             xpath:(//div[normalize-space()='State is Required!'])
${Validation_District}          xpath:(//div[normalize-space()='District is Required!'])
${Validation_PrptAddr}          xpath:(//div[normalize-space()='Property Address is Required!'])
${Validation_PrptTyp}           xpath:(//div[normalize-space()='Area Type is Required!'])
${Validation_Area} 			    xpath:(//div[normalize-space()='Land in square feet is Required!'])
${Validation_CurValue} 		    xpath:(//div[normalize-space()='Current Value is Required!'])
${Validation_OwnedType} 	    xpath:(//div[normalize-space()='Owned Type is Required!'])
${Validation_Owner} 		    xpath:(//div[normalize-space()='Name of land owner is Required!'])
${Validation_Relationship}      xpath:(//div[normalize-space()='Relationship is Required!'])
${Validation_Other}             xpath:(//div[normalize-space()='Other Relation is Required!'])
${Validation_PurchaseDate}      xpath:(//div[normalize-space()='Purchase Date is required!'])
${Validation_VendorName}        xpath:(//div[normalize-space()='Vendor Name is required!'])
${Validation_AnnEarn} 		    xpath:(//div[normalize-space()='Required! Maximum 11 Characters Allowed'])
${Validation_Accusation}        xpath:(//*[@ng-show='APRForm.Conviction.$error.required'])
#css:#HolidayModal > div > div > div.modal-header > button
#xpath:./html/body/div[1]/div[5]/div/div/div/main/div[3]/div/div/div[1]/button


*** Keywords ***
Open the browser with the eHRMS url
    open browser   ${URL}   ${Browser}
    Maximize Browser Window

Close the Browser Session
    close browser