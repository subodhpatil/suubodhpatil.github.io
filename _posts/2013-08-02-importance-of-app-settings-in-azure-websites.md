---
title: "Importance of app settings in Azure websites"
date: 2013-08-02 12:00:00 +0530
omit_modified_date: true
categories: [Historical Technical Articles]
tags: [azure, app-settings, asp-net]
description: "Azure app settings in a 2013 website deployment."
---

*Originally published August 2, 2013 on [WordPress](https://subodhpatil.wordpress.com/2013/08/02/importance-of-app-settings-in-azure-websites/); the original also links to an earlier MSDN publication. Preserved for historical reference; Azure interfaces and security practices have changed.*

In the Azure portal's website configuration, the **app settings** section allowed settings to be supplied to a deployed application. These values did not edit the existing `web.config` file, and updating `web.config` did not change the values shown in the portal.

To try this, the original article suggested the following:

1. In the Azure portal website's **Configure** section, add an app setting named `MyName` with the value `Patil`, then save it.
2. In Visual Studio, create a website and add the following to `web.config`:

   ```xml
   <appSettings>
     <add key="MyName" value="Subodh" />
   </appSettings>
   ```

3. Add a test page that reads the setting, for example:

   ```csharp
   Label1.Text = WebConfigurationManager.AppSettings["MyName"];
   ```

4. Run the project locally: it displays `Subodh`, read from `web.config`. Publish the website to Azure and run it there: the portal setting supplies `Patil` instead.

The original article discussed using portal settings to avoid storing sensitive values in a project's `web.config` and changing that file with each publication. Portal access alone is not a complete secrets-management strategy: use current guidance on access controls and dedicated secret stores for sensitive values.

The article originally also appeared on [MSDN Blogs](https://blogs.msdn.com/b/subodhpatil/archive/2013/08/02/importance-app-settings-in-azure-website-portal.aspx).
