*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${Dashboard_Name}                           css:.breadcrumb-elements


*** Keywords ***
Verify Page loaded
	Page Should Contain Element         ${Dashboard_Name}
	Element Text Should Be              ${Dashboard_Name}    Admin Dashboard

