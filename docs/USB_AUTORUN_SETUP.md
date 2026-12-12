# USB AutoRun Creator Experiment

This document records the USB AutoRun workflow shown in the project's December 12, 2026 screen recordings. It describes the observed setup; it is not a claim that every Windows computer will automatically run files from a USB drive.

## Purpose

Demonstrate a benign local Windows automation script from an ordinary USB flash drive and understand the difference between USB AutoRun-style workflows and USB HID keyboard emulation.

## Test environment

- USB device: ordinary USB flash drive (mass-storage device)
- USB drive letter shown: `G:\`
- Application shown: SamLogic USB AutoRun Creator
- Script: `GREEN_TERMINAL.VBS`
- Operating system recorded by the project owner: Windows 11 Home Single Language

## Files shown in the USB setup

The recording shows the application using `G:\green_terminal.vbs` as the source and `G:\` as the destination. The application reports creating/copying these items:

- `AUTORUN.INF`
- `STARTDOC.EXE`
- `STARTDOC.INF`
- `GREEN_TERMINAL.VBS`

The optional icon and label fields appear to be left blank in the recording.

## Observed result

The other recording shows a maximized Command Prompt with green text and a recursive directory listing produced by:

```bat
color a & dir /s
```

The VBS script is a harmless demonstration. It opens Command Prompt and lists directory contents; it does not collect credentials, upload data, or delete files.

## Important application requirement

The SamLogic application window states that the file opens automatically on computers where USB AutoRun Creator is installed. Therefore, the observed result must be understood as a workflow with a companion-software requirement.

The recordings do not establish that the USB drive will launch the script on an arbitrary Windows computer, nor do they show a test on a second computer. Do not describe this as universal plug-and-play AutoRun.

## AutoRun is not USB HID

This experiment uses a mass-storage flash drive and a software-assisted launch workflow. It does not change the flash drive into a USB keyboard and does not demonstrate HID keystroke injection.

A USB Rubber Ducky-style HID demonstration requires a device/controller and firmware capable of presenting itself as a USB HID keyboard. Keep any future HID learning separate and use only harmless test actions on computers you own or are authorized to test.

## Safe retest checklist

1. Review the VBS source before running it.
2. Use a test computer and USB drive that you own or are authorized to use.
3. Confirm whether the companion AutoRun Creator software is installed on that test computer.
4. Insert the USB drive and observe what happens; do not disable Windows security controls to force execution.
5. Record the Windows version, application version, drive letter, and exact result.
6. If testing on another computer, obtain permission first and record that as a separate test.

## Evidence and limitations

The project owner's screen recordings show the application configuration and the resulting command window. They do not prove behavior on other Windows versions, machines without the companion software, or systems with different security policies.
