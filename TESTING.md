# Testing & Verification

Every scenario in `docs/scenario-index.md` carries a status badge. This is
what makes the repo trustworthy at a glance instead of a pile of
unverified Vagrantfiles.

## Badge meanings

- 🟢 **verified** - a tester ran every command in the scenario's README,
  in order, on a clean VM, and confirmed the documented Wazuh alert
  actually fired.
- 🟡 **needs-retest** - was verified once, but a dependency (OS version,
  tool version, upstream image) has likely changed since; needs a fresh
  pass.
- 🔴 **broken** - a tester hit a blocker that isn't yet resolved. Must
  have a linked issue describing where it breaks.
- ⚪ **unverified** - not yet tested by anyone. This is the default for
  every new scenario idea and every freshly-opened PR.

## How to become a tester

Open an issue using the `tester-signup` template, or just comment on any
scenario issue saying which one you're testing. No approval needed to
start - just claim it so two people aren't duplicating the same run.

## Verification steps

1. Spin up the scenario from a clean state (`vagrant destroy -f` first
   if you'd run it before).
2. Follow the README's "Attack walkthrough" section exactly as written,
   command by command.
3. Confirm the "What Wazuh should show" section is accurate - actually
   check the dashboard or `active-responses.log` for the named rule ID.
4. If everything matched the README: open a PR updating that scenario's
   badge to 🟢 in `docs/scenario-index.md`, and note your OS/tool
   versions in the PR description.
5. If something didn't match: open an issue using the
   `scenario-report` template instead - describe exactly where it broke,
   with the error output. Don't silently fix and move on; let a
   maintainer or the next contributor see the full picture.

## Review process

A PR (new scenario or a fix) needs one maintainer approval before merge.
Reviewers check: does it follow the folder template in
`CONTRIBUTING.md`, does it stay inside the guardrails in `AGENTS.md`,
and is the verification badge justified by what's actually in the PR
description.

## Future: CI

Not built yet, and not urgent - GitHub Actions runners don't support
nested virtualization well, so VirtualBox-based CI is a real lift (would
likely mean moving scenario runners to a self-hosted runner or a
libvirt/KVM-based CI image instead of a stock GitHub-hosted runner).
Worth revisiting once there's enough contributor volume that manual
verification becomes the bottleneck - until then, the badge system above
is the source of truth.
