# Ex.No 2 – Virtual Machine – C Compiler

## Aim
To install a C compiler in the virtual machine created using VirtualBox and execute simple programs.

## Procedure

**Step 1:** Install the VMware Player / VirtualBox and host the virtual machine (e.g. CorePlus / Tiny Core Linux).

**Step 2:** Open the VirtualBox/VMware workstation and power on the virtual machine.

![Step 1-2 - VM running](images/step01.png)

**Step 3:** After the guest OS loads, open the terminal and type the command to install the compiler toolchain:

```bash
tc@box:~$ tce-load -wi compiletc
```

![Step 3 - tce-load command](images/step02.png)

**Step 4:** Wait for all dependencies (`bison`, `gettext`, `file`, `diffutils`, `compiletc`, etc.) to download and install; the prompt returns once complete.

![Step 4 - downloading dependencies](images/step03.png)

**Step 5:** Open the text editor from the terminal:

```bash
tc@box:~$ sudo editor
```

![Step 5 - opening editor](images/step04.png)

**Step 6:** Type the C program (see [`code/leapyear.c`](code/leapyear.c)) in the editor window and save it with a `.c` extension.

![Step 6 - program in editor](images/step05.png)

**Step 7:** Exit the editor with `CTRL+Q`, which returns control to the terminal window.

**Step 8:** Compile the program:

```bash
tc@box:~$ cc leapyear.c
```

**Step 9:** Run the compiled program:

```bash
tc@box:~$ ./a.out
```

See [`output/output.txt`](output/output.txt) for the full compile + run session and output.

## Code
[`code/leapyear.c`](code/leapyear.c) — checks whether a given year is a leap year.

## Output
```
tc@box:~$ cc demo.c
tc@box:~$ ./a.out
Enter year: 1991
1991 is not a Leap Year
tc@box:~$
```
(Full session saved in [`output/output.txt`](output/output.txt))

## Result
Thus a C compiler was installed in the virtual machine created using VirtualBox, and a simple C program was compiled and executed successfully.
