# Cloud workflow: Codex, Codespaces and GitHub Actions

This repository keeps the original Stickman Video Director Skill and adds a cloud development path. Codex is the directing/coding agent; Codespaces is the interactive Linux workspace; Actions is the repeatable render runner. Neither service replaces the Skill's style-specific planning, approval or visual-review requirements.

## GitHub Codespaces

1. Open this repository on GitHub and choose **Code → Codespaces → Create codespace on main**.
2. Wait for `.devcontainer/setup.sh` to install Node 20 dependencies, Python render dependencies, FFmpeg and fonts.
3. Run `node skills/directing-stickman-videos/scripts/autopilot.mjs doctor`.
4. Open the Skill at `skills/directing-stickman-videos/SKILL.md` in Codex and ask it to follow the selected Code Engine style. Codex should read `AGENTS.md` automatically, then read the full Skill and required style references.
5. Keep project source files in the repository (for example `projects/my-video/`) and keep generated `output/` folders out of commits.

## GitHub Actions cloud rendering

The **Cloud Render** workflow can validate or render a prepared Code Engine project committed to the repository.

1. Prepare a project using the Skill's workflow and save its `project.json`, narration, captions, scene code and local assets under a project directory in the repository.
2. Commit and push the project source. Do not commit secrets or generated output files.
3. Open **Actions → Cloud Render → Run workflow**.
4. Set `project_path` to the directory containing `project.json` (example: `projects/my-video`) and choose validation or rendering.
5. When the job finishes, download the `stickman-video-output` artifact from the workflow run. The artifact contains the project's `output/` directory.

The workflow uses an Ubuntu runner with FFmpeg/FFprobe, Node 20 and the pinned Python cloud dependencies. It has a 60-minute job timeout and a 14-day artifact retention period. GitHub Actions usage is subject to the account's current minutes, storage and concurrency limits; it is not unlimited compute.

## Supported automation boundary

The shared `scripts/autopilot.mjs` dispatcher handles B1–B4, B6 and B8 projects. B5 and B7 use dedicated production routes and are not yet wired into this generic workflow. A · Model Engine needs external video-generation services and explicit credit/budget authorization, so this workflow does not call those services. The workflow only renders project assets already prepared and committed to the repository.

## Local commands in Codespaces

```bash
node skills/directing-stickman-videos/scripts/autopilot.mjs doctor
npm test --prefix skills/directing-stickman-videos
node skills/directing-stickman-videos/scripts/autopilot.mjs validate projects/my-video/project.json
node skills/directing-stickman-videos/scripts/autopilot.mjs render projects/my-video/project.json
```

Rendering writes to `projects/my-video/output/`. The command's technical success is not a substitute for the selected style's required inspection of the actual MP4 and audio.
