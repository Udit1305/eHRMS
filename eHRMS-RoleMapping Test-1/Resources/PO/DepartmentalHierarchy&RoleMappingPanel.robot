*** Settings ***
Library     SeleniumLibrary
Library     Collections
Library    String

*** Variables ***
${Panel_Name}                               css:.col-lg-6
${departmentDropdownId}                     Department_Id
${subdepartmentDropdownId}                  SubDepartment_Id
${officeLeveldropdownId}                    OfficeLevelId
${regionOrDistrictDropdownId}               ddlDynamic
${officeNameDropdownId}                     Office_Id
${filterButton}                             xpath:(//input[@value="Filter"])
${mapRoleButton}                            xpath:(//input[@value="Map Role"])
${resetButton}                              xpath:(//input[@value="Reset"])
${DefaultValue}                             object:null

${roleButton}                               xpath:(//*[@class='dropdown-toggle ng-binding ng-scope btn btn-default'])
${assignedRoles}                            xpath:(//*[@role='row'])
${AcceptingOfficer_chkboox}                 xpath:(//span[normalize-space()="Accepting Officer"])
${Approver_Chkbox}                          xpath:(//span[normalize-space()='Approver'])
${Employee_Chkbox}                          xpath:(//span[normalize-space()='Employee'])
${EstablishmentInchargeClerk_Chkbox}        xpath:(//span[normalize-space()='Establishment Incharge clerk'])
${EstablishmentInchargeOfficer_Chkbox}      xpath:(//span[normalize-space()='Establishment incharge officer'])
${External_chkbox}                          xpath:(//span[normalize-space()="External"])
${OfficeAdmin_Chkbox}                       xpath:(//span[normalize-space()='Office Admin'])
${Recommender_chkbox}                       xpath:(//span[normalize-space()="Recommender"]}
${ReportingOfficer_chkbox}                  xpath:(//span[normalize-space()="Reporting Officer"])
${Reviewer_chkbox}                          xpath:(//span[normalize-space()="Reviewer"]}
${ReviewingOfficer_chkbox}                  xpath:(//span[normalize-space()="Reviewing Officer"])
${TransferAdmin_chkbox}                     xpath:(//span[normalize-space()="Transfer Admin"])

${checkAllOption}                           xpath:(//a[@id="selectAll"])
${uncheckAllOption}                         xpath:(//a[@id="deselectAll"])
${saveButton}                               btnSave
${Popup_Window}                             xpath:(//*[@class="swal2-popup swal2-modal swal2-show"])
${Success_Message}                          xpath:(//*[@class="swal2-content" and @style="display: block;"])
${successMessageText}                       Mapping Saved Successfully.
${Popup_OK_Button}                          xpath:(//*[@type = "button" and @class="swal2-confirm swal2-styled"])

*** Keywords ***
Verify Page loaded
	Page Should Contain Element             ${Panel_Name}
	Element Text Should Be                  ${Panel_Name}    Role Mapping with (Department/HOD/Organization/Office)

Modify String
	[Arguments]                             ${String}
	Log    ${String}
	@{splitString} =                        Split String                        ${string}       "
	Log    ${splitString}
	${modifiedString} =                     Get String Value From List          ${splitString}
	RETURN                                  ${modifiedString}

Get String Value From List
	[Arguments]                             ${splitedString}
	${modifiedString} =     Get From List   ${splitedString}    1
	Log    ${modifiedString}
	RETURN                                  ${modifiedString}

Select Department from dropdown by Modifying String
	[Arguments]                             ${Department}
	${Department} =                         Modify String                       ${Department}
	select from list by value               ${departmentDropdownId}             ${Department}

Select Hod/Organization from dropdown by Modifying String
	[Arguments]                             ${SubDepartment}
	${SubDepartment} =                      Modify String                       ${SubDepartment}
	select from list by value               ${subdepartmentDropdownId}          ${SubDepartment}

Select Office Level from dropdown by Modifying String
	[Arguments]                             ${OfficeLevel}
	${OfficeLevel} =                        Modify String                       ${OfficeLevel}
	Select From List By Value               ${officeLeveldropdownId}            ${OfficeLevel}

Select Hod/Organization from dropdown
	[Arguments]                             ${SubDepartment}
	select from list by value               ${subdepartmentDropdownId}          ${SubDepartment}

Select Office Level from dropdown
	[Arguments]                             ${OfficeLevel}
	Select From List By Value               ${officeLeveldropdownId}            ${OfficeLevel}

Select Value as per Office level dropdown
	[Arguments]                             ${DistrictOrRegion}
	Select From List By Value               ${regionOrDistrictDropdownId}       ${DistrictOrRegion}

Select Office Name
	[Arguments]                             ${OfficeName}
	Select From List By Value               ${officeNameDropdownId}             ${OfficeName}

Click Filter button
	Click Element                           ${filterButton}

Verify Assigned Role
	${Row_Count}=                           get element count                   ${assignedRoles}
	Set Global Variable                     ${Row_Count}
	Log                                     ${Row_Count}

Click on Map Role button
	    Click Element                       ${mapRoleButton}

Click on Reset Button
		Click Element                       ${resetButton}

Click on Role Button
	click button        ${roleButton}

Select Check All Option
	Click Element       ${checkAllOption}

Select Uncheck All Option
	Click Element       ${uncheckAllOption}

Select Accepting Officer checkbox
	Click Element       ${AcceptingOfficer_chkboox}

Select Approver checkbox
	Click Element       ${Approver_Chkbox}

Select Employee checkbox
    Click Element       ${Employee_Chkbox}

Select Establishment Incharge Clerk checkbox
    Click Element       ${EstablishmentInchargeClerk_Chkbox}

Select Establishment Incharge Officer checkbox
    Click Element       ${EstablishmentInchargeOfficer_Chkbox}

Select External checkbox
    Click Element       ${External_chkbox}

Select Office Admin checkbox
    Click Element       ${OfficeAdmin_Chkbox}

Select Reccomender checkbox
	Click Element       ${Recommender_chkbox}

Select Reporting checkbox
	Click Element       ${ReportingOfficer_chkbox}

Select Reviewer checkbox
	Click Element       ${Reviewer_chkbox}

Select Reviewing Officer checkbox
	Click Element       ${ReviewingOfficer_chkbox}

Select Transfer Admin checkbox
	Click Element       ${TransferAdmin_chkbox}

Click on Save button and verify Message
	Click Element       ${saveButton}
	wait until element is visible   ${Popup_Window}     5s
    element text should be      ${Success_Message}      Mapping Saved Successfully.
	wait until element is visible   ${Popup_OK_Button}  5s

Click on Ok button on Success Message Window
    click button      ${Popup_OK_Button}

