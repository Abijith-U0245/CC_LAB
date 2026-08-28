# Ex.No 5 – Simulate a Cloud Scenario Using CloudSim

## Aim
To simulate a cloud scenario using CloudSim and run a scheduling algorithm that is not present in CloudSim.

## Procedure

**Step 1:** Download Eclipse IDE for Java Developers (Windows x86_64) from:
https://www.eclipse.org/downloads/packages/release/kepler/sr1/eclipse-ide-java-developers

![Step 1 - Eclipse download page](images/step01.png)

**Step 2:** Download `cloudsim-3.0.3` from the GitHub repository:
https://github.com/Cloudslab/cloudsim/releases/tag/cloudsim-3.0.3

![Step 2 - CloudSim GitHub release](images/step02.png)

**Step 3:** Download `commons-math3-3.6.1` from the Apache Commons Math site:
https://commons.apache.org/proper/commons-math/download_math.cgi

![Step 3 - Apache Commons Math download](images/step03.png)

**Step 4:** Extract the downloaded Eclipse, `cloudsim-3.0.3` and Apache Commons Math archives into a local folder.

![Step 4 - Downloaded files](images/step04.png)

**Step 5:** Navigate to the unzipped Eclipse folder and open `eclipse.exe`.

![Step 5 - Eclipse folder](images/step05.png)

**Step 6:** In Eclipse, go to **File > New > Project** to open the New Project wizard.

![Step 6 - File > New > Project](images/step06.png)

**Step 7:** In the *New Project* wizard, select **Java Project** and click **Next**.

![Step 7 - Select Java Project](images/step07.png)

**Step 8:** Enter the **Project name** as `CloudSim`.

![Step 8 - Project name](images/step08.png)

**Step 9:** Uncheck **Use default location**, click **Browse**, and select the path where `cloudsim-3.0.3` was extracted, then click **Next**.

![Step 9 - Select location](images/step09.png)

**Step 10:** Ensure the folder navigated to contains the `bin`, `docs`, `examples`, `jars` and `sources` sub-folders of CloudSim.

![Step 10 - Browse for folder](images/step10.png)

**Step 11:** Click **Next** to proceed to the project settings.

![Step 11 - Project settings](images/step11.png)

**Step 12:** Open the **Libraries** tab; if `commons-math3-3.x.jar` is not already listed, click **Add External JARs**.

![Step 12 - Libraries tab](images/step12.png)

**Step 13:** Browse to the extracted `commons-math` folder, select `commons-math3-3.x.jar` and click **Open**.

![Step 13 - Select commons-math3 jar](images/step13.png)

**Step 14:** Verify the external JAR is now listed in the build path and click **Finish** to configure the project (may take 2–3 minutes).

![Step 14 - Finish project configuration](images/step14.png)

**Step 15:** Once configured, open **Project Explorer** and confirm the CloudSim project structure is correctly imported.

![Step 15 - Project Explorer](images/step15.png)

**Step 16:** Navigate to `examples > org.cloudbus.cloudsim.examples` and double-click `CloudSimExample1.java` to open it.

![Step 16a - Package Explorer](images/step16.png)

![Step 16b - CloudSimExample1.java opened](images/step17.png)

**Step 17:** Run the example via **Run > Run** (or `Ctrl+F11`) to execute `CloudSimExample1.java`.

![Step 17 - Run menu](images/step18.png)

**Step 18:** On successful execution, the Console displays the Datacenter/VM/Cloudlet simulation log ending with a `SUCCESS` status table.

![Step 18a - Console output](images/step19.png)

![Step 18b - Console output continued](images/step20.png)

![Step 18c - Final SUCCESS result](images/step21.png)

## Result
Thus the cloud scenario was simulated successfully using CloudSim in the Eclipse environment.
