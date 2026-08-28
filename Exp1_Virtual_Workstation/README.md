# Ex.No 1 – Virtual Workstation

## Aim
To install VirtualBox / VMware / an equivalent open source cloud Workstation with different flavours of Linux or Windows OS on top of Windows 8 and above.

## Procedure

**Step 1:** Go to the VirtualBox website (https://www.virtualbox.org/wiki/Downloads) in the browser — this is where the VirtualBox setup file is downloaded from.

**Step 2:** Click on the **Download VirtualBox** button (blue button) on the page.

![Step 1](images/step01.png)

**Step 3:** Click on the **Windows hosts** link shown below the "VirtualBox platform packages" section.

![Step 3](images/step02.png)

**Step 4:** Open the downloaded VirtualBox `.exe` file. The VirtualBox installation window opens.

![Step 4](images/step03.png)

**Step 5:** Click **Next** on the Welcome window of the Setup Wizard.

![Step 5](images/step04.png)

**Step 6:** Choose the installation folder and click **Next**.

**Step 7:** Choose the features to install (Custom Setup) and click **Next**.

![Step 7](images/step05.png)

**Step 8:** Click **Yes** on the Network Interfaces warning to allow the installer to reset the network connection temporarily.

![Step 8](images/step06.png)

**Step 9:** Click **Install** when prompted. VirtualBox begins installing.

![Step 9 - Ready to Install](images/step07.png)

**Step 10:** Click **Finish**. The installer closes and VirtualBox opens automatically.

![Step 10 - Installation complete](images/step08.png)

**Step 11:** Open VirtualBox and click **New**. Fill in the form:
- **Name:** any name relevant to the OS being installed
- **Installation path:** keep default
- **ISO Image:** select the ISO of the OS to install
- **Type / Version:** select the appropriate OS type and version/architecture

![Step 11 - Create VM](images/step09.png)

**Step 12:** Click **Next** and allocate resources:
- Base Memory: `512 MB`
- Processors: `1 CPU`

Click **Next**.

![Step 12 - Hardware](images/step10.png)

**Step 13:** In the Virtual Hard Disk wizard, set the **Disk size** to `2.00 GB`, click **Next**, review the configuration summary, and click **Finish**. This returns to the VirtualBox Manager home page.

![Step 13 - Virtual Hard Disk](images/step11.png)

**Step 14:** Select the newly created virtual machine and click **Start** to begin the guest OS installation wizard.

![Step 14 - VM created](images/step12.png)

**Step 15:** Follow the installation wizard of the guest OS (e.g. Windows 98) until setup completes and the desktop is shown.

![Step 15a - Setup wizard](images/step13.png)

![Step 15b - Guest OS desktop](images/step14.png)

## Result
Thus VirtualBox was installed successfully on the Windows host machine, and a guest Operating System (Windows 98) was installed and run inside the virtual machine successfully.
