<img width="917" height="216" alt="image" src="https://github.com/user-attachments/assets/66df98ed-90cd-4786-b2ba-6dbdd1a9202e" />**Lab 4: SAML single sign-on with Microsoft Entra ID**

## Goal
Configure SAML SSO for a test app, control who can use it, and troubleshoot a failed sign-in.

## Setup
Test tenant only
- App: Microsoft Entra SAML Toolkit (Enterprise apps > New application)
- Two ordinary (non-admin) test users: `sso-allowed` and `sso-blocked`

## Build
1.  Add the app from the gallery
<img width="437" height="375" alt="image" src="https://github.com/user-attachments/assets/ad53204d-5237-4d7c-9d8d-d184f676b895" />

2. Navigate to SSO and select "SAML" method.
<img width="590" height="289" alt="image" src="https://github.com/user-attachments/assets/960ddf5a-e53a-424a-8761-a7723f473a81" />

3. Edit the Basic SAML Configuration. Since I am doing for a home lab, the app provides the URL. But in an enter prise enviroment, you can check MS learn or the vendor support page for the URL and the setup guide.

4. Download Certificate (Raw); note Login URL, Microsoft Entra Identifier, Logout URL

5. Now navigate to the app page and setup the SAML configuration for the app side. 
<img width="769" height="207" alt="image" src="https://github.com/user-attachments/assets/75ea28e5-7c06-4e14-bd8f-56b09178e948" />

6. On the Entra end, edit the SAML configuration based on the values from the SAML config from the app's end.
<img width="422" height="117" alt="image" src="https://github.com/user-attachments/assets/dc15a2e8-1f7e-4a0e-a55c-6353e137488e" />

## SSO Assignment.
After te SSO setup, assign the SSO login to users or groups. Here I am assigning it to some indiviusal user for testing.
<img width="917" height="216" alt="image" src="https://github.com/user-attachments/assets/f026059b-2976-4aea-8c9f-979a2596fc9b" />

# Test 
Here we should see 2 different result. 
User assigned the SSO should be able to login using SSO.
Any user that are not assigned should get an error message.

1. SSO-allowed: Signing using the user who has been assigned SSO login.
<img width="428" height="364" alt="image" src="https://github.com/user-attachments/assets/74cce734-1292-4000-95fa-41ce846dbe68" />
<img width="378" height="160" alt="image" src="https://github.com/user-attachments/assets/2e844761-dbe1-4be5-a34c-c6b3ca805a24" />

   





