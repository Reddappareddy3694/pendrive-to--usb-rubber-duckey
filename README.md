# Pendrive to USB Rubber Ducky? — USB HID Learning Lab

A beginner-friendly, safety-first lab for understanding USB devices, Windows automation, and USB Human Interface Device (HID) demonstrations.

> **Important:** An ordinary USB flash drive cannot normally be turned into a USB Rubber Ducky by adding a VBS file or changing its contents. Most flash drives expose USB Mass Storage functionality; a Rubber Ducky acts as a USB keyboard (HID). That requires hardware whose firmware/controller supports HID emulation, or a separate programmable HID-capable board.

## Goals

- Learn the difference between USB Mass Storage and USB HID.
- Understand what Windows Script Host (VBScript) can automate locally.
- Run harmless CMD demonstrations on a computer you own or are authorized to use.
- Explore benign USB HID keyboard demonstrations using suitable programmable hardware.
- Document Windows security controls and safe testing practices.

## Repository layout

```text
.
├── README.md
├── docs/
│   ├── USB_AUTORUN_SETUP.md
│   └── USB_HID_STARTER_GUIDE.md
└── scripts/
    └── GREEN_TERMINAL.VBS
```

## Quick start: GREEN_TERMINAL.VBS

1. Download `scripts/GREEN_TERMINAL.VBS`.
2. Open it in Notepad and review the contents.
3. Save it with the `.vbs` extension if needed.
4. Run it on your own Windows PC.
5. A maximized Command Prompt opens, changes its text to green, and lists the current directory recursively with `dir /s`.
6. Close the Command Prompt with `exit` or the window close button.

The script only displays a directory listing. It does not copy, delete, upload, or modify files.

## Experiment log: USB AutoRun

**Status: Successfully demonstrated on the project owner's setup.**

- Hardware: ordinary USB flash drive (mass-storage device).
- Application shown in the recording: SamLogic USB AutoRun Creator.
- Script selected: `G:\green_terminal.vbs`.
- Destination shown: USB drive root (`G:\`).
- Files reported as created/copied by the application: `AUTORUN.INF`, `STARTDOC.EXE`, `STARTDOC.INF`, and `GREEN_TERMINAL.VBS`.
- Operating system recorded by the project owner: Windows 11 Home Single Language.
- Observed result: a maximized Command Prompt displayed green text and ran `dir /s`.

**Important limitation:** The application window states that automatic opening works on computers where USB AutoRun Creator is installed. The recordings do not establish universal execution on other computers or a successful second-computer test. Do not assume that an ordinary USB drive will launch scripts automatically on arbitrary Windows systems.

See [the USB AutoRun setup and experiment notes](docs/USB_AUTORUN_SETUP.md) for the observed configuration, generated files, requirements, limitations, and safe retest checklist.

This workflow does **not** turn the flash drive into a USB HID keyboard. AutoRun-style software workflows and USB HID are separate technologies.

## Learning path

1. Read [the USB HID starter guide](docs/USB_HID_STARTER_GUIDE.md).
2. Run the local Windows automation sample.
3. Review the [USB AutoRun experiment](docs/USB_AUTORUN_SETUP.md).
4. Identify whether separate programmable hardware supports USB HID.
5. Test only a harmless keyboard demonstration on a computer you control.
6. Record the hardware model, firmware, Windows version, and observed behavior.

## Safety and authorization

- Test only on devices and computers you own or have explicit permission to use.
- Do not use this project to collect credentials, extract saved passwords, bypass security controls, or execute commands on someone else's computer.
- Do not assume a USB drive's autorun behavior: Windows restricts automatic execution from USB mass-storage media, and third-party AutoRun tools may have additional requirements.
- Review every script and payload before running or connecting hardware.

## License

No license has been added yet. Until one is chosen, the repository is publicly viewable but reuse is not automatically granted.
