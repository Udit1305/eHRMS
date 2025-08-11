*** Settings ***
Resource    ../Resources/PO/HomePage.robot
Resource    ../Resources/PO/LoginWithUserNamePanel.robot
Resource    ../Resources/PO/UserDashbordPanel.robot
Resource    ../Resources/PO/TopNav.robot
Resource    ../Resources/PO/DepartmentalHierarchy&RoleMappingPanel.robot

*** Variables ***

*** Keywords ***
Navigate to eHRMS Portal
	HomePage.Navigate to eHRMS Home page
	HomePage.Verify Page loaded

Go to Login Options and select Login With User Name option
	HomePage.Click on Login Option
	HomePage.Select Login Option: Login With User Name
	LoginWithUserNamePanel.Verify Page loaded

Perform Login
	[Arguments]         ${userName}    ${password}
	LoginWithUserNamePanel.Provide User Name & Password    ${userName}    ${password}
	LoginWithUserNamePanel.Fill Captcha and Login on Panel
	Sleep    10s

Verify User login
	UserDashbordPanel.Verify Page loaded

Select Master > Departmental Hierarchy Role Mapping into Top Nav
	TopNav.Click on Masters
	Sleep    5s
	TopNav.Click on Departmental Hierarchy Role Mapping in Masters
	Sleep    5s

Provide Maaping to Ministry, HOD & Other Office Levels in Department
	[Arguments]         ${Department}       ${SubDepartment}
	Provide Role Mapping to Ministry Offices in Department    ${Department}
	DepartmentalHierarchy&RoleMappingPanel.Click on Reset Button
	Dictionary Input: Provide Role Mapping to HOD & Below Levels Offices in Department    ${Department}       ${SubDepartment}

Perform Login on Panel
	[Arguments]     ${User_Name}    ${Password}
	Navigate to eHRMS Portal
	Go to Login Options and select Login With User Name option
	Perform Login    ${User_Name}    ${Password}
	Verify User login

Provide Role Mapping to Ministry Offices in Department
	[Arguments]         ${Department}
	DepartmentalHierarchy&RoleMappingPanel.Select Department from dropdown by Modifying String    ${Department}
	Sleep    5s
	${OfficeLevels} =   Get List Items    ${officeLeveldropdownId}      values=True
	FOR    ${OfficeLevel}    IN    @{OfficeLevels}
		IF    '${OfficeLevel}' != '${DefaultValue}'
	        DepartmentalHierarchy&RoleMappingPanel.Select Office Level from dropdown    ${OfficeLevel}
	        Sleep    2s
	        ${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
	        FOR    ${OfficeName}    IN    @{OfficeNames}
	            IF    '${OfficeName}' != '${DefaultValue}'
	                DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                Sleep    5s
	                DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                Sleep    5s
	                DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                IF    ${Row_Count} == 1
		                DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
		                Sleep    5s
		                DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
		                DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
		                DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
		                DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
		                DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
		                DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
		                DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
		                sleep    5s
		                DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
		            ELSE
		                CONTINUE
		            END
	            ELSE
	                CONTINUE
	            END
	        END
	    ELSE
	        CONTINUE
	    END
	END

Provide Role Mapping to HOD & Below Levels Offices in Department
	[Arguments]         ${Department}       ${SubDepartment}
	DepartmentalHierarchy&RoleMappingPanel.Select Department from dropdown by Modifying String    ${Department}
	Sleep    5s
	DepartmentalHierarchy&RoleMappingPanel.Select Hod/Organization from dropdown    ${SubDepartment}
	Sleep    2s
	${OfficeLevels} =   Get List Items    ${officeLeveldropdownId}      values=True
	FOR    ${OfficeLevel}    IN    @{OfficeLevels}
	    IF    '${OfficeLevel}' != '${DefaultValue}'
	        DepartmentalHierarchy&RoleMappingPanel.Select Office Level from dropdown    ${OfficeLevel}
	        Sleep    2s
	        ${Status}=     Run Keyword And Return Status   Page Should Contain Element     ${regionOrDistrictDropdownId}
			IF  '${Status}' == 'False'
				${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
	            Log List    ${OfficeNames}
	            FOR    ${OfficeName}    IN    @{OfficeNames}
	                IF    '${OfficeName}' != '${DefaultValue}'
	                    DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                    Sleep    2s
	                    DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                    Sleep    2s
	                    DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                    IF    ${Row_Count} == 1
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
	                        Sleep    2s
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
	                        DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
	                        sleep    2s
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
	                    ELSE
	                         CONTINUE
	                    END
	                ELSE
	                    CONTINUE
	                END
	            END
	        ELSE
	            ${RegionOrDistrictValues}=      Get List Items      ${regionOrDistrictDropdownId}      values=True
	            FOR     ${RegionOrDistrict}     IN      @{RegionOrDistrictValues}
	                IF    '${RegionOrDistrict}' != '${DefaultValue}'
	                    DepartmentalHierarchy&RoleMappingPanel.Select Value as per Office level dropdown    ${RegionOrDistrict}
                        sleep   5s
                        ${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
                        Log List    ${OfficeNames}
                        FOR    ${OfficeName}    IN    @{OfficeNames}
	                        IF    '${OfficeName}' != '${DefaultValue}'
	                            DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                            sleep   2s
	                            DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                            Sleep   2s
	                            DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                            IF    ${Row_Count} == 1
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
		                            Sleep    2s
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
		                            DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
		                            sleep    2s
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
		                        ELSE
		                            CONTINUE
		                        END
	                        ELSE
	                            CONTINUE
	                        END
	                    END
	                ELSE
						CONTINUE
					END
				END
			END
		ELSE
			CONTINUE
		END
	END

Provide Role Mapping to Division District or block Offices
	[Arguments]         ${Department}       ${SubDepartment}        ${OfficeLevel}
	DepartmentalHierarchy&RoleMappingPanel.Select Department from dropdown by Modifying String    ${Department}
	Sleep   5s
	DepartmentalHierarchy&RoleMappingPanel.Select Hod/Organization from dropdown    ${SubDepartment}
	Sleep   5s
	DepartmentalHierarchy&RoleMappingPanel.Select Office Level from dropdown    ${OfficeLevel}
	Sleep   5s
	${RegionOrDistrictValues}=      Get List Items      ${regionOrDistrictDropdownId}      values=True
	FOR     ${RegionOrDistrict}     IN      @{RegionOrDistrictValues}
	    IF    '${RegionOrDistrict}' != '${DefaultValue}'
	    DepartmentalHierarchy&RoleMappingPanel.Select Value as per Office level dropdown    ${RegionOrDistrict}
        sleep   5s
        ${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
        Log List    ${OfficeNames}
            FOR    ${OfficeName}    IN    @{OfficeNames}
	            IF    '${OfficeName}' != '${DefaultValue}'
	                DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                    sleep   2s
	                    DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                    Sleep   2s
	                    DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                        IF    ${Row_Count} == 1
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
		                        Sleep    2s
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
		                        DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
		                        sleep    2s
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
		                    ELSE
		                        CONTINUE
		                    END
	            ELSE
	                CONTINUE
	            END
	        END
	    ELSE
			CONTINUE
		END
	END

Dictionary Input: Provide Role Mapping to HOD & Below Levels Offices in Department
	[Arguments]         ${Department}       ${SubDepartment}
	DepartmentalHierarchy&RoleMappingPanel.Select Department from dropdown by Modifying String    ${Department}
	Sleep    5s
	DepartmentalHierarchy&RoleMappingPanel.Select Hod/Organization from dropdown by Modifying String    ${SubDepartment}
	Sleep    2s
	${OfficeLevels} =   Get List Items    ${officeLeveldropdownId}      values=True
	FOR    ${OfficeLevel}    IN    @{OfficeLevels}
	    IF    '${OfficeLevel}' != '${DefaultValue}'
	        DepartmentalHierarchy&RoleMappingPanel.Select Office Level from dropdown    ${OfficeLevel}
	        Sleep    2s
	        ${Status}=     Run Keyword And Return Status   Page Should Contain Element     ${regionOrDistrictDropdownId}
			IF  '${Status}' == 'False'
				${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
	            Log List    ${OfficeNames}
	            FOR    ${OfficeName}    IN    @{OfficeNames}
	                IF    '${OfficeName}' != '${DefaultValue}'
	                    DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                    Sleep    2s
	                    DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                    Sleep    2s
	                    DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                    IF    ${Row_Count} == 1
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
	                        Sleep    2s
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
	                        DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
	                        sleep    2s
	                        DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
	                    ELSE
	                         CONTINUE
	                    END
	                ELSE
	                    CONTINUE
	                END
	            END
	        ELSE
	            ${RegionOrDistrictValues}=      Get List Items      ${regionOrDistrictDropdownId}      values=True
	            FOR     ${RegionOrDistrict}     IN      @{RegionOrDistrictValues}
	                IF    '${RegionOrDistrict}' != '${DefaultValue}'
	                    DepartmentalHierarchy&RoleMappingPanel.Select Value as per Office level dropdown    ${RegionOrDistrict}
                        sleep   5s
                        ${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
                        Log List    ${OfficeNames}
                        FOR    ${OfficeName}    IN    @{OfficeNames}
	                        IF    '${OfficeName}' != '${DefaultValue}'
	                            DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                            sleep   2s
	                            DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                            Sleep   2s
	                            DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                            IF    ${Row_Count} == 1
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
		                            Sleep    2s
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
		                            DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
		                            sleep    2s
		                            DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
		                        ELSE
		                            CONTINUE
		                        END
	                        ELSE
	                            CONTINUE
	                        END
	                    END
	                ELSE
						CONTINUE
					END
				END
			END
		ELSE
			CONTINUE
		END
	END

Dictionary Input: Provide Role Mapping to Division District or block Offices
	[Arguments]         ${Department}       ${SubDepartment}        ${OfficeLevel}
	DepartmentalHierarchy&RoleMappingPanel.Select Department from dropdown by Modifying String    ${Department}
	Sleep   5s
	DepartmentalHierarchy&RoleMappingPanel.Select Hod/Organization from dropdown by Modifying String    ${SubDepartment}
	Sleep   5s
	DepartmentalHierarchy&RoleMappingPanel.Select Office Level from dropdown by Modifying String    ${OfficeLevel}
	Sleep   5s
	${RegionOrDistrictValues}=      Get List Items      ${regionOrDistrictDropdownId}      values=True
	FOR     ${RegionOrDistrict}     IN      @{RegionOrDistrictValues}
	    IF    '${RegionOrDistrict}' != '${DefaultValue}'
	    DepartmentalHierarchy&RoleMappingPanel.Select Value as per Office level dropdown    ${RegionOrDistrict}
        sleep   5s
        ${OfficeNames} =    Get List Items    ${officeNameDropdownId}   values=True
        Log List    ${OfficeNames}
            FOR    ${OfficeName}    IN    @{OfficeNames}
	            IF    '${OfficeName}' != '${DefaultValue}'
	                DepartmentalHierarchy&RoleMappingPanel.Select Office Name    ${OfficeName}
	                    sleep   2s
	                    DepartmentalHierarchy&RoleMappingPanel.Click Filter button
	                    Sleep   2s
	                    DepartmentalHierarchy&RoleMappingPanel.Verify Assigned Role
	                        IF    ${Row_Count} == 1
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Map Role button
		                        Sleep    2s
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Role Button
		                        DepartmentalHierarchy&RoleMappingPanel.Select Approver checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Employee checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Clerk checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Establishment Incharge Officer checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Select Office Admin checkbox
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Save button and verify Message
		                        sleep    2s
		                        DepartmentalHierarchy&RoleMappingPanel.Click on Ok button on Success Message Window
		                    ELSE
		                        CONTINUE
		                    END
	            ELSE
	                CONTINUE
	            END
	        END
	    ELSE
			CONTINUE
		END
	END