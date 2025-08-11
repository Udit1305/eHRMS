*** Settings ***
Documentation   Provide Role to Departments
Resource        ../Resources/Common.robot
Resource        ../Resources/eHRMS-RoleMapping.robot
Test Setup      Common.Open the Browser and navigate to Login Panel
Test Teardown   Common.Close the Browser Session

#robot -d results tests/rolemapping.robot
*** Test Cases ***
#Provide Departmental Hierarchy & Role Mapping for Ministry
#	Given eHRMS-RoleMapping.Perform Login on Panel    ${User_Name}    ${Password}
#	When eHRMS-RoleMapping.Select Master > Departmental Hierarchy Role Mapping into Top Nav
#	Then eHRMS-RoleMapping.Provide Role Mapping to Ministry Offices in Department    ${DepartmentHierarchy.Department_Id}

#====================================================================================================

Provide Departmental Hierarchy & Role Mapping to HOD and below Departments
	[Tags]      123
	Given eHRMS-RoleMapping.Perform Login on Panel    ${User_Name}    ${Password}
	When eHRMS-RoleMapping.Select Master > Departmental Hierarchy Role Mapping into Top Nav
	Then eHRMS-RoleMapping.Dictionary Input: Provide Role Mapping to HOD & Below Levels Offices in Department    ${DepartmentHierarchy.Department_Id}    ${DepartmentHierarchy.SubDepartment_Id}

#====================================================================================================

#Provide Departmental Hierarchy & Role Mapping to Ministry, HOD and below Departments
#	eHRMS-RoleMapping.Perform Login on Panel    ${User_Name}    ${Password}
#	eHRMS-RoleMapping.Select Master > Departmental Hierarchy Role Mapping into Top Nav
#	eHRMS-RoleMapping.Provide Maaping to Ministry, HOD & Other Office Levels in Department    ${DepartmentHierarchy.Department_Id}    ${DepartmentHierarchy.SubDepartment_Id}

#====================================================================================================

#Provide Department Hierarchy & Role Mapping to Division/Region or below level Department and it's offices
#	eHRMS-RoleMapping.Perform Login on Panel    ${User_Name}    ${Password}
#	eHRMS-RoleMapping.Select Master > Departmental Hierarchy Role Mapping into Top Nav
#	eHRMS-RoleMapping.Dictionary Input: Provide Role Mapping to Division District or block Offices    ${DepartmentHierarchy.Department_Id}    ${DepartmentHierarchy.SubDepartment_Id}    ${DepartmentHierarchy.OfficeLevel_Id}

#====================================================================================================

