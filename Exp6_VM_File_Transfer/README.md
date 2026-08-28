# Ex.No 6 – Transfer Files From One Virtual Machine To Another Virtual Machine

## Aim
To find a procedure to transfer files from one virtual machine to another virtual machine.

## Procedure

There are three common ways to transfer files between virtual machines:
- Copy and Paste
- USB Drive
- Network Share

### Method 1: Copy and Paste Data in VirtualBox
With the virtual machine running, select **Devices > Drag and Drop**. Choose from **Host to Guest**, **Guest to Host**, or **Bidirectional** (default is *Disabled*). For best results, use **Bidirectional**.

### Method 2: Share Files From a USB Stick in VirtualBox
**Step 1:** Enable USB access from within VirtualBox — this requires the **VirtualBox Extension Pack**, downloaded from https://www.virtualbox.org/wiki/Downloads

**Step 2:** Insert the USB device, open VirtualBox, go to **File > Preferences > Extensions**, click **+**, browse to the downloaded Extension Pack, click **Open**, then **Install** when prompted.

**Step 3:** Confirm USB is enabled in **Settings > USB**.

![Step 3 - Enable USB Controller](images/step01.png)

### Method 3: Create a Share in VirtualBox
**Step 1:** Install **VirtualBox Guest Additions** via **Devices > Install Guest Additions**, browsing for the appropriate EXE file; follow the prompts with default options and **Finish**.

**Step 2:** Launch VirtualBox and open **Devices > Shared Folders > Shared Folders Settings**. Click **+**, then in **Folder Path** click the arrow and select **Other**. Browse the host OS for the folder to share, highlight it, and click **Select Folder**.

**Step 3:** In the **Add Share** window, give the share a name (keeping the same name in the guest OS as in the host OS is recommended). Check **Auto-mount** and **Make permanent**, then click **OK**.

![Step 3 - Add Share dialog](images/step02.png)

**Step 4:** From the guest OS, the share appears in the usual location for network shares (e.g. under **Network Locations** in Windows Explorer).

## Result
Thus the procedure to transfer files from one virtual machine to another virtual machine was executed successfully.
