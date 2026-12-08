---
title: "Enable ‘sa’ login on SQL Server installation done from Azure VM gallery"
date: 2014-09-06 12:00:00 +0530
omit_modified_date: true
categories: [Historical Technical Articles]
tags: [azure, sql-server, authentication]
description: "A historical account of SQL Server authentication on an Azure VM."
---

*Originally published September 6, 2014 on [WordPress](https://subodhpatil.wordpress.com/2014/09/06/enable-sa-login-on-sql-server-installation-done-from-azure-vm-gallary/). Preserved for historical reference; the interface and security guidance may have changed.*

When creating a SQL Server machine from the Windows Azure VM gallery, attempting to log in as `sa` could produce error 18456. This error can occur for other reasons too; select **Show technical details** to inspect the severity and state. The original article listed these states:

| Error state | Description |
| --- | --- |
| 2 and 5 | Invalid user ID |
| 6 | Attempt to use a Windows login name with SQL Authentication |
| 7 | Login disabled and password mismatch |
| 8 | Password mismatch |
| 9 | Invalid password |
| 11 and 12 | Valid login but server access failure |
| 13 | SQL Server service paused |
| 18 | Change password required |

In the scenario discussed, Windows authentication worked, but `sa` login failed. Resetting the password alone did not address the configuration: the Azure VM installation had not enabled SQL Server login, also called mixed-mode authentication.

1. Log in using Windows authentication.
2. In Object Explorer, right-click the root server node and select **Properties**.
3. On the **Security** page, change the authentication mode from Windows Authentication to **SQL Server and Windows Authentication** and select **OK**.
4. Right-click the server node and select **Restart**.
5. Try logging in as `sa`. If needed, use Security and then the `sa` login properties to reset the password.

The [original article](https://subodhpatil.wordpress.com/2014/09/06/enable-sa-login-on-sql-server-installation-done-from-azure-vm-gallary/) includes screenshots. Enabling SQL authentication and using the built-in `sa` account has security implications; evaluate current Microsoft guidance and your environment before changing authentication settings.
