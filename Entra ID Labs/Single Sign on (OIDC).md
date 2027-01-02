# Lab: OpenID Connect SSO with Microsoft Entra ID

Used Claude to create a python app which I registered in Entra ID and configured the OIDC SSO.

# Goal
Protect a web page with single sign-on using OIDC. Only a signed-in user can load the protected photo.

**Sign in flow:**

<img width="330" height="206" alt="image" src="https://github.com/user-attachments/assets/f1bab862-7e23-40c1-8642-c988874f4127" />

# Step 1
Register the app in Entra ID. Here I named the app after the legendary actor "Clint Eastwood".
<img width="330" height="206" alt="image" src="https://github.com/user-attachments/assets/a7372479-0e09-4521-bc57-c9ddb2006410" />

# Step 2
Set the web redirect URL to 
http://localhost:5000/auth/callback and http://localhost:5000/.
<img width="742" height="219" alt="image" src="https://github.com/user-attachments/assets/cb54ac49-009a-4d8d-8cdb-129fd20c86be" />

# Step 3
Create a client secret and save it.
<img width="610" height="93" alt="image" src="https://github.com/user-attachments/assets/d3c7bfc7-dd99-4da6-96a2-d7512aca202b" />

If you want the SSO to work only on targeted users, then change the Assignement required to "Yes" and then assign the sso to the required users and groups.
<img width="629" height="256" alt="image" src="https://github.com/user-attachments/assets/9dea1208-8d51-4fe6-8afc-5df5003269ef" />

Once the App has been registered and configured, you will need to fill in the Client ID, Tenant ID and Secret onto the python file and then run it.

# Step 4
Run the script.
python -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
copy env.example .env      # then fill it in
.venv\Scripts\python app.py
<img width="449" height="58" alt="image" src="https://github.com/user-attachments/assets/5399b29e-dcbf-4bc0-81ff-5939784765f4" />

# Step 5
Open the URL http://localhost:5000
<img width="941" height="561" alt="image" src="https://github.com/user-attachments/assets/b997b8f6-7f67-4767-820c-4200e7b372f4" />

# Step 6
Sign in with the users account who has been granted the SSO login.
<img width="363" height="326" alt="image" src="https://github.com/user-attachments/assets/2a820c5d-fdfd-4d05-be14-e09ad5ce5499" />

# Step 7
It will successfully login using the SSO and take you to the landing page.
<img width="752" height="443" alt="image" src="https://github.com/user-attachments/assets/9f6298b2-bfe6-412d-87c1-1954305cccbb" />

# Summary
I built a lab where a Python (Clint Eastwood) app, made with Claude's help, uses OpenID Connect SSO with Microsoft Entra ID to protect a photo page. I registered the app, set the redirect URI, added a client secret and got sign-in working.

The main problems were setup related: the wrong folder, a misnamed and badly formatted .env file, and an invalid client secret error. The key lessons were to use the secret Value, restart the app after changing .env, read the terminal for the real error and never share secrets.








