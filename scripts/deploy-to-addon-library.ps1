#Requires -Version 5.1
<#
.SYNOPSIS
    Uploads a built collection to the Addon Collection Library on contensive.com.

.DESCRIPTION
    Thin wrapper that imports the shared deploy-to-addon-library module from
    contensive-skills\shared-scripts\ and calls Invoke-AddonLibraryDeploy with the
    parameters for this repo.

    TODO: verify this placeholder works correctly for this repo.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$CollectionName,
    [Parameter(Mandatory)][string]$CollectionPath,
    [Parameter(Mandatory)][string]$DeploymentPath,
    [string]$UiPath = '',
    [string]$TargetDomain = 'www.contensive.com'
)

$ErrorActionPreference = 'Stop'

Import-Module (Join-Path $PSScriptRoot '..\..\contensive-skills\shared-scripts\deploy-to-addon-library.psm1') -Force

Invoke-AddonLibraryDeploy `
    -CollectionName $CollectionName `
    -CollectionPath $CollectionPath `
    -DeploymentPath $DeploymentPath `
    -UiPath         $UiPath `
    -TargetDomain   $TargetDomain