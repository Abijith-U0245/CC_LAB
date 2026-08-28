# Ex.No 4 – Use the GAE Launcher to Launch the Web Applications

## Aim
To use the GAE launcher to launch the web applications.

## Procedure

**Step 1:** Create a new Cloud Console project or retrieve the project ID of an existing project to use.

**Step 2:** Go to the project page.

**Step 3:** Install and then initialize the Google Cloud SDK.

**Step 4:** Download the SDK.

**Step 5:** Create a website to host on Google App Engine.

**Step 6:** Basic structure for the project.

**Step 7:** This guide uses the following structure for the project:
- `app.yaml` — configures the settings of the App Engine application.
- `www/` — directory to store all static files (HTML, CSS, images, JavaScript).
- `css/` — directory to store stylesheets.
- `style.css` — basic stylesheet that formats the look and feel of the site.
- `images/` — optional directory to store images.
- `index.html` — an HTML file that displays content for the website.
- `js/` — optional directory to store JavaScript files.

**Step 8: Create the `app.yaml` file.**
The `app.yaml` file is a configuration file that tells App Engine how to map URLs to static files. Create a directory with the same name as the project ID, and inside it create `app.yaml` with the following content — see [`code/app.yaml`](code/app.yaml):

```yaml
runtime: python27
api_version: 1
threadsafe: true

handlers:
- url: /
  static_files: www/index.html
  upload: www/index.html

- url: /(.*)
  static_files: www/\1
  upload: www/(.*)
```

**Step 9: Create the `index.html` file.**
Create an HTML file that will be served when someone navigates to the root page of the website, and store it in the `www` directory — see [`code/index.html`](code/index.html):

```html
<html>
  <head>
    <title>Hello, world!</title>
    <link rel="stylesheet" type="text/css" href="/css/style.css">
  </head>
  <body>
    <h1>Hello, world!</h1>
    <p>
      This is a simple static HTML file that will be served from Google App
      Engine.
    </p>
  </body>
</html>
```

**Step 10: Deploy the application to App Engine.**
Run the following command from within the root directory of the application, where `app.yaml` is located:

```bash
gcloud app deploy
```

Optional flags:
- Use `--project` to specify an alternate Cloud Console project ID other than the default configured in the `gcloud` tool: `--project [YOUR_PROJECT_ID]`
- Use `-v` to specify a version ID, otherwise one is generated automatically: `-v [YOUR_VERSION_ID]`

**Step 11: View the application.**
To launch the browser and view the deployed app at `https://PROJECT_ID.REGION_ID.r.appspot.com`, run:

```bash
gcloud app browse
```

## Code
- [`code/app.yaml`](code/app.yaml) — App Engine configuration file.
- [`code/index.html`](code/index.html) — Static home page served by the app.

## Result
Thus the GAE launcher was used to launch the web application successfully and it was executed successfully.
