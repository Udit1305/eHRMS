*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${masterLink}                               xpath:(//a[@data-toggle='dropdown']/span[normalize-space()="Master"])
${departmentalHierarchy&RoleMapping}        xpath:(//span[normalize-space()="Departmental Hierarchy Role Mapping"])

*** Keywords ***
Click on Masters
	Click Element                       ${masterLink}

Click on Departmental Hierarchy Role Mapping in Masters
	Click Element                       ${departmentalHierarchy&RoleMapping}