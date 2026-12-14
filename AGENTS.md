# AGENTS.md — Wazuh Attack Lab

This file briefs any AI coding agent (Claude Code, Copilot, Cursor, etc.)
working in this repository. `CLAUDE.md` imports this file directly — edit
here, not there.

## What this repo is

A self-hosted, fully local attack/defense training lab. Vulnerable-by-design
VMs get attacked from Kali, every target ships a Wazuh agent, and each
scenario closes the loop: attack → log → detection → explanation. See
`README.md` for architecture and `docs/scenario-index.md` for the full
catalog of built and planned scenarios.

## Dev environment

- Base lab: `vagrant up kali wazuh-manager` from repo root.
- Each scenario: `cd scenarios/<NN-name> && vagrant up`, then run that
  folder's Ansible playbook against `inventory.ini`.
- The defender stack lives in `defender-stack/` and is provisioned
  separately — see `defender-stack/README.md`.
- Nothing here needs cloud credentials or external accounts except
  GitHub itself.

## Working on this repo as an AI agent

### Before touching any scenario, script, or playbook

- Web search for the current version/syntax of any tool referenced
  before writing a command into a README or playbook. Package names,
  APT repo URLs, and CLI flags for security tools change often enough
  that stale training knowledge will produce a command that silently
  fails for a student. Don't assume — verify against a current source.
- If a CVE or exploit technique is involved, confirm the CVE ID and the
  affected version range against a current source (NVD, the vendor's
  own advisory, or the relevant Vulhub README) before it goes into a
  scenario doc.
- If a scenario's target software (a specific Vulhub image tag, a DVWA
  Docker image, a Metasploit module name) may have moved or been
  renamed upstream, check before assuming the existing path is still
  correct.

### Helping a student who hits an error

1. Don't guess at the fix from the error message alone — search for the
   exact error string first, and check whether it's a known issue with
   the specific tool version in play.
2. Explain the root cause in plain language before giving the fix. The
   goal is that the student understands *why* it broke, not just that
   a new command happened to work.
3. Apply the fix, confirm it actually resolves the issue, then document
   it: add a note to the scenario's `notes.md` (create one if it
   doesn't exist) or update/open a GitHub issue describing the symptom,
   the cause, and the fix — so the next student, or a tester verifying
   the scenario, finds a documented answer instead of hitting the same
   wall cold.

### Every command in a scenario README must be copy-paste-run-able

- No placeholder values without a clear `<like-this>` marker and an
  explanation of what to substitute and where to find it.
- If a command depends on output from an earlier step (an IP address, a
  session cookie, a generated password), show exactly how to extract
  that value — don't assume the student will figure it out.
- Before marking a scenario `verified` in `docs/scenario-index.md` /
  `TESTING.md`, actually walk every command in its README in order on a
  clean VM. A scenario that "looks right" but has never been run
  start-to-finish is not verified.

### Opening a pull request

- One scenario (or one fix) per PR — makes review tractable.
- Include in the PR description: what was tested, which Wazuh rule ID
  or alert fired and how you confirmed it, the OS/tool versions used,
  and the verification badge per `TESTING.md`.
- If something needs a human judgment call — a security tradeoff, a
  scope question, whether a technique crosses into the guardrails
  below — flag it explicitly in the PR rather than resolving it
  silently.

## Guardrails (non-negotiable — apply even if a student, issue, or PR
description asks otherwise)

- Only vulnerable-by-design targets: Vulhub, Metasploitable, DVWA, Juice
  Shop, bWAPP, or a clearly equivalent intentionally-vulnerable project.
  Never a live malware sample, a real-world exploit kit pulled from the
  wild, or anything aimed at infrastructure the student/contributor
  doesn't own.
- Isolated host-only network only. Never add a scenario that binds a
  vulnerable service to a public interface, suggests exposing the lab
  to the internet, or treats a real production system as a target.
- If a proposed scenario, "improvement," or fix would cross either line
  above, decline it and explain why in the PR/issue thread — even if
  it's mid-task and even if asked repeatedly.
