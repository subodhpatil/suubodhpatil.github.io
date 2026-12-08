---
title: "Install ARR on Azure PaaS VM"
date: 2015-03-12 12:00:00 +0530
omit_modified_date: true
categories: [Historical Technical Articles]
tags: [azure, iis, reverse-proxy]
description: "Installing Application Request Routing on an Azure cloud service in 2015."
---

*Originally published March 12, 2015 on [WordPress](https://subodhpatil.wordpress.com/2015/03/12/install-arr-on-azure-paas-vm/). Preserved for historical reference; Azure services, downloads, and instructions may have changed.*

This article describes how to install ARR 3.0 on Azure cloud service VMs on startup. You may want to use ARR as a reverse proxy. Find more about [Application Request Routing](https://www.iis.net/learn/extensions/planning-for-arr/using-the-application-request-routing-module).

ARR is an out-of-band module that can be installed via Web Platform Installer with all dependencies. Manual setups are also [available for download](https://www.iis.net/downloads/microsoft/application-request-routing). Installing ARR and its dependencies on cloud service startup is tricky: the Web Farm Framework and Disk Cache also need to be installed.

Install the packages in this order, placing them in the Azure web application solution:

1. [Web Farm Framework](https://download.microsoft.com/download/5/7/0/57065640-4665-4980-A2F1-4D5940B577B0/webfarm_v1.1_amd64_en_US.msi)
2. [ARR](https://download.microsoft.com/download/6/3/D/63D67918-483E-4507-939D-7F8C077F889E/requestRouter_x64.msi)
3. [Disk Cache](https://download.microsoft.com/download/1/1/a/11a5a75a-5ddc-4821-88ca-2abe02a32ed3/ExternalDiskCache_amd64_en-us.msi)
4. [Disk Cache Update Patch](https://download.microsoft.com/download/D/E/9/DE90D9BD-B61C-43F5-8B80-90FDC0B06144/ExternalDiskCachePatch_amd64.msp)

Create a web role application with ASP.NET MVC 4 using Visual Studio 2013 and add an `InstallArr.cmd` file. This article assumes that you know how to [execute a startup command on Azure role start](https://msdn.microsoft.com/en-us/library/azure/hh974417.aspx). Set the build action of each setup file and `InstallArr.cmd` to **Content** and Copy to Output Directory to **Copy Always**, so the files are available in the bin folder.

Write the command file:

```bat
cls
msiexec /i ARRSetup\webfarm_v1.1_amd64_en_US.msi /qn /log C:\installWebFarmLog.txt
ping -n 5 127.0.0.1 > nul
msiexec /i ARRSetup\requestRouter_x64.msi /qn /log C:\installARRLog.txt
ping -n 15 127.0.0.1 > nul
msiexec /i ARRSetup\ExternalDiskCache_amd64_en-us.msi /qn /log C:\installDiskCacheLog.txt
ping -n 15 127.0.0.1 > nul
msiexec /p ARRSetup\ExternalDiskCachePatch_amd64.msp /qn /log C:\installDiskCachePatch.txt
ping -n 5 127.0.0.1 > nul
%windir%\system32\inetsrv\appcmd.exe set config -section:system.webServer/proxy /enabled:"True" /commit:apphost >> C:\setProxyLog.txt
exit /b 0
```

The commands install the setups one by one. The `ping` commands provide a delay between installations. The Disk Cache patch has the `.msp` extension and uses the `/p` switch. The `appcmd` line enables ARR as a reverse proxy; adjust IIS settings to suit your use.

In the cloud service project's service definition file, call the command:

```xml
<Startup>
  <Task commandLine="InstallArr.cmd" executionContext="elevated" taskType="background" />
</Startup>
```

Build the solution and package it for deployment to the Azure cloud service. Once deployed, remotely access the VM to check whether ARR is installed.
