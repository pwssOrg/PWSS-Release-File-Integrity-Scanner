!\[Integrity Hash — PWSS](assets/logo-logo.png)



\# Integrity Hash

\## Windows 11 Installation Guide



\*\*File Integrity Monitoring (FIM)\*\*



A straightforward guide to installing and configuring Integrity Hash on Windows 11.



\---



\## 1. Before you begin



Make sure you have:



\- Windows 11.

\- An active internet connection during installation.

\- Access to the Integrity Hash installation package.



\*\*Important:\*\* An internet connection is required only during installation. Once installation is complete, Integrity Hash runs fully offline.



\## 2. Start the installation



1\. Open the `windows\_11\_installer` folder.

2\. Locate the file named `install`.

3\. Double-click `install` to start the installation.

4\. Follow the instructions displayed by the installer.



The installer will automatically check your Java installation and download the required components.



\## 3. Required components



\### Java Development Kit (JDK)



The installer checks whether Java is installed and whether the installed version meets the minimum requirement.



\- If Java is missing or the installed version is older than Java 21, you will be asked whether you want to install JDK 25.

\- Press `Y` to approve the installation.



\### PostgreSQL



PostgreSQL is downloaded and installed automatically as part of the installation process.



No separate database installation is necessary.



\## 4. PostgreSQL password



During installation, you will be asked to create a PostgreSQL password.



Please note:



\- The password is stored in your Windows environment variables.

\- Choose a password that you do not use for any other account or service.

\- You do not need to remember this password after installation.



The application uses this password to establish its database connection.



\## 5. Your Integrity Hash account



After installation, Integrity Hash will prompt you to create your application user account.



This is your personal login for accessing the local Integrity Hash server.



\*\*Important:\*\*



\- Choose your password carefully.

\- Your application password cannot be changed through the application.

\- Changing it requires reinstalling Integrity Hash.

\- Your password is securely hashed and cannot be retrieved or viewed, including through direct database access.



Keep your login credentials safe.



\## 6. PostgreSQL configuration



Integrity Hash uses a dedicated PostgreSQL installation configured specifically for the application.



The installation is designed to avoid conflicts with existing PostgreSQL installations.



The following configuration is applied automatically:



\- \*\*Installation location:\*\* PostgreSQL is installed directly on the `C:` drive.

\- \*\*Network port:\*\* A non-default PostgreSQL port is used.

\- \*\*Windows services:\*\* No PostgreSQL services are installed.

\- \*\*Startup behaviour:\*\* PostgreSQL runs when Integrity Hash is launched and does not automatically start with Windows.



You do not need to configure PostgreSQL manually.



\## 7. SSL configuration



SSL is configured automatically during installation to protect communication between the application's components.



Encryption is configured for both connections:



\- \*\*Database to backend:\*\* Protects communication between PostgreSQL and the local backend.

\- \*\*Frontend to backend:\*\* Protects communication between the application interface and the local backend.



\### Certificates and environment variables



The installer provides default SSL certificates and configures the necessary certificate passwords in your Windows environment variables.



These certificates provide encrypted communication between the local application components and help protect against local traffic interception.



Since Integrity Hash is open source, you are also free to generate and configure your own SSL certificates if you prefer to manage your own certificate infrastructure.



If you need assistance with custom certificates, contact PWSS for support.



\*\*Important:\*\*



Do not modify or remove the environment variables created during installation unless you understand their purpose.



They contain configuration values required for the application to operate correctly.



\---



\## 8. Installation complete



That's it!



Once installation has finished, Integrity Hash is ready to use.



You can now:



\- Log in using your Integrity Hash account.

\- Configure the directories you want to monitor.

\- Establish your initial scanning baseline.

\- Start performing file integrity scans.



No internet connection is required for normal application operation.



\---



\## Support and further information



For additional information, documentation or assistance, visit:



\*\*Website:\*\* \[https://pwss.dev](https://pwss.dev)



\*\*Support:\*\* support@pwss.dev



\*\*Security:\*\* security@pwss.dev



\---



\*\*Integrity Hash\*\*  

\*Open Source. Security First.\*



Developed by PWSS.

