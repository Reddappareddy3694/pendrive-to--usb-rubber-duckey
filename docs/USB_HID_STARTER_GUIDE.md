# USB HID Starter Guide

## 1. Understand the hardware first

A typical USB flash drive is a USB Mass Storage device. It stores files; it does not become a keyboard just because a VBS file is copied onto it.

A USB Rubber Ducky is a device that presents itself as a USB Human Interface Device (HID), commonly a keyboard. Its hardware and firmware are designed to send keystrokes to a host.

**Conclusion:** You generally cannot convert an ordinary thumb drive into a Rubber Ducky through software alone. Use a separate programmable board that explicitly supports USB HID, or purpose-built HID hardware.

## 2. Choose suitable learning hardware

Examples of boards commonly used for USB HID learning include:
- Arduino Leonardo
- Arduino Micro
- Compatible ATmega32U4-based Pro Micro boards

Check the exact board documentation before buying. Not every board marketed as an Arduino or Pro Micro supports native USB HID.

You will also need:
- A USB data cable (not charge-only)
- Arduino IDE or the board vendor's supported development environment
- A computer you own or are authorized to test

## 3. Prepare a safe test

1. Use your own Windows PC.
2. Open Notepad manually.
3. Create a new blank document.
4. Keep the Notepad window focused.
5. Connect your programmed HID-capable board.
6. Confirm that it types only the harmless test phrase shown below.
7. Unplug the board when the test is complete.

Do not test on public, shared, or third-party computers.

## 4. Harmless Arduino HID example

For a compatible board with the Arduino Keyboard library, this example types a fixed message. It does not open programs, run commands, read files, or access credentials.

```cpp
#include <Keyboard.h>

void setup() {
  delay(3000); // Allow time to focus the blank Notepad window.

  Keyboard.begin();
  Keyboard.print("Authorized USB HID learning test.");
  Keyboard.press(KEY_RETURN);
  Keyboard.releaseAll();
  Keyboard.end();
}

void loop() {
  // No repeated actions.
}
```

Upload the sketch to a compatible board, then follow the safe test steps above. The board types once after the short startup delay.

## 5. Understand the Windows VBS sample

The companion `scripts/GREEN_TERMINAL.VBS` file is a local Windows automation example, not USB HID firmware.

It:
- Opens Command Prompt in a maximized window.
- Changes the console text color to green with `color a`.
- Runs `dir /s` from the folder containing the VBS file.
- Keeps the Command Prompt open so you can inspect the output.

To close the Command Prompt, type `exit` or close its window. Maximized is not the same as exclusive full-screen mode.

## 6. Troubleshooting

- **Board does not appear as a keyboard:** Confirm the exact board supports native USB HID and that the correct board/port is selected in the IDE.
- **No keystrokes appear:** Use a known-good USB data cable and make sure Notepad is focused before connecting the board.
- **Sketch does not compile:** Confirm the board package and Keyboard library are appropriate for your exact board.
- **VBS does not run:** Check that the file ends in `.vbs`, not `.vbs.txt`, and review the script in Notepad before running it.

## 7. Safety checklist

- [ ] I own the computer or have explicit permission to test it.
- [ ] I reviewed the sketch and script before running them.
- [ ] The HID demo types only the fixed harmless phrase.
- [ ] I do not collect passwords, tokens, or other private data.
- [ ] I do not use HID to bypass security controls or run commands without the owner's knowledge.
