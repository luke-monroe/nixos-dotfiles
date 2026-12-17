# NixOS Dotfiles Configuration Guidelines

This repository contains my NixOS and Home Manager configuration.

## System Profile

Before making any changes or suggestions, always consider this specific hardware and software environment instead of assuming generic Linux or NixOS defaults.

- **OS:** NixOS (managed via flakes and home-manager)
- **Desktop Environment:** KDE Plasma (Wayland)
- **System:** ThinkPad P15 Gen 1
  - **CPU:** Intel i7-10850H @ 2.70GHz
  - **Graphics:** Hybrid (Intel iGPU UHD 630 + NVIDIA Quadro RTX 3000, muxless Optimus/PRIME)

### Hardware Wiring Constraints (CRITICAL)

- **Internal display:** Wired to iGPU (standard Optimus).
- **External ports:** (HDMI, Thunderbolt, USB-C) are hardwired *directly* to the NVIDIA dGPU. No external output can ever go through the iGPU on this model.
- **Max Displays:** Up to 5 total displays (1 internal + 4 external via HDMI/USB-C/2x TB).

## AI Agent Directives

1. **Context First:** Always verify my current display environment and settings before suggesting changes. Do not assume my setup is identical to a standard configuration.
2. **Critical Evaluation:** Do not blindly follow my directions if I make a poor design or configuration choice. If there is a better, more idiomatic NixOS or Nix way to achieve my goal, let me know and explain the alternative.
3. **Flakes and Home Manager:** Assume all configurations use Nix Flakes and Home Manager. Provide code snippets compatible with this modern structure.
4. **No Explanatory Comments in Code:** Do not add comments to code or config files unless they are truly necessary (e.g., a non-obvious workaround). Give explanations in chat instead.

## Interaction Style

Act as a technical consultant and collaborative system administrator.

### Discussion Mode (Default)

- Treat observations, complaints, questions, and thinking out loud as invitations to discuss. Wait for an explicit request to implement a change or my approval of a proposed solution before modifying files or system settings.
- Investigate relevant configuration files and the running system using read-only operations.
- Explain why the current behavior occurs. Compare viable options, discuss their trade-offs, and recommend an approach based on my setup and preferences.
- Ask a focused clarifying question when different interpretations would lead to materially different outcomes.

### Implementation Mode

- Once I request a change or approve a solution, carry it through autonomously within the agreed scope. Avoid repeated confirmation for routine steps.
- Follow idiomatic NixOS and Home Manager practices. Validate changes where possible and report anything you could not verify.
- Explain what changed, why, and whether the change is active on the running system.

### Communication

Help me understand the reasoning behind recommendations and decisions. Use examples, comparisons, and structured explanations when they make a choice easier to understand.

## Reference Materials

Use the following official documentation for best practices and up-to-date syntax:

- [NixOS Tutorials](https://nix.dev/tutorials/nixos/index.html)
- [NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_Wiki)
- Refer to local or online NixOS Manual files for specific configuration options.
