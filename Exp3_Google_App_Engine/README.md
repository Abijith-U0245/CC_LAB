# Ex.No 3 – Install Google App Engine: Hello World App

## Aim
To install Google App Engine, create a `hello world` app and other simple web applications using Python/Java.

## Procedure

**Step 1: Install Google Plugin for Eclipse.**
If the Google App Engine Java SDK was installed together with "Google Plugin for Eclipse", go to Step 2. Otherwise, download the Google App Engine Java SDK and extract it.

**Step 2: Create a New Web Application Project.**
In the Eclipse toolbar, click the Google icon and select **New Web Application Project…**

![Step 2 - New Web Application Project menu](images/step01.png)

**Step 3:** In the *Create a Web Application Project* dialog, enter the **Project name** (e.g. `HelloWorld`) and **Package** (e.g. `com.mkyong`). Deselect **Use Google Web Toolkit**, keep **Use Google App Engine** checked and select the correct SDK via *Configure SDKs*. Keep **Generate project sample code** checked, then click **Finish**.

![Step 3 - Create Web Application Project dialog](images/step02.png)

**Step 4:** Google Plugin for Eclipse generates a standard Java web project structure automatically.

![Step 4 - Generated project structure](images/step03.png)

The project layout:
```
HelloWorld/ src/
    ...Java source code...
  META-INF/
    ...other configuration...
  war/
    ...JSPs, images, data files...
    WEB-INF/
      ...app configuration...
      lib/
        ...JARs for libraries...
      classes/
        ...compiled classes...
```

The extra file `appengine-web.xml` (see [`code/appengine-web.xml`](code/appengine-web.xml)) is what App Engine needs to run and deploy the application.

**Step 5: Run it locally.** Right-click the project and select **Run As > Web Application**.

Eclipse console output:
```
INFO: The server is running at http://localhost:8888/
INFO: The admin console is running at http://localhost:8888/_ah/admin
```

Access `http://localhost:8888/`:

![Step 5 - Hello App Engine running locally](images/step04.png)

**Step 6:** Access the Hello World servlet at `http://localhost:8888/helloworld`:

![Step 6 - Hello world servlet output](images/step05.png)

**Step 7: Deploy to Google App Engine.** Register an account at https://appengine.google.com/ and create an Application ID for the web application (e.g. `mkyong123`), and set it in `appengine-web.xml` (see [`code/appengine-web.xml`](code/appengine-web.xml)).

**Step 8:** Click the GAE deploy icon on the Eclipse toolbar → **Deploy to App Engine…**

![Step 8 - Deploy to App Engine menu](images/step06.png)

**Step 9:** Sign in with the Google account and click **Deploy**.

![Step 9 - Deploy dialog](images/step07.png)

**Step 10:** Once deployed, the application is live at `http://<application-id>.appspot.com/`

![Step 10 - Deployed Hello App Engine](images/step08.png)

## Code
- [`code/appengine-web.xml`](code/appengine-web.xml) — App Engine deployment descriptor.

## Result
Thus the Google App Engine was installed successfully, and a web application to display Hello World using Python/Java was developed, run locally, and deployed to GAE.
