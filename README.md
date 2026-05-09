# ComfyUI + ZLUDA on NixOS

This repository contains a unified `shell.nix` designed to get **ComfyUI** running with **ZLUDA** hardware acceleration on NixOS. 

None of the hard work was done by me; I only mashed up things I found that others much more smarter than me had done.

#### There are two main bits to this `nix-shell` file:
*   **The Shell Environment:** environment and dependency management was found on [David Penkowoj's site](https://davidpenkowoj.de/projects/generative-ai-using-comfyui-on-nixos/).
*   **The ZLUDA Overlay:** how to get ZLUDA to work with it was found on the [NixOS Discourse](https://discourse.nixos.org/t/overlaying-packages-using-cuda-to-use-zluda/45374) by user **'kiara'**.

#### The script was written by me, it's what I've found by trial and error to work best on my hardware:
*   **CPU** Ryzen 9 5900X
*   **GPU** Radeon RX 7900 XT
*   **RAM** 64G
