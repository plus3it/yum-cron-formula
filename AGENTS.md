# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

Configures yum-cron and a Postfix SASL client for update notifications. The `yum-cron` state includes three state files:

- `yum-cron.yum-cron` installs `postfix`, `cyrus-sasl-plain`, `mailx`, and `yum-cron`. It appends SASL client settings to `/etc/postfix/main.cf`.
- `yum-cron.mk-sasl-maps` adds the sender to `/etc/postfix/sasl_passwd` and `/etc/postfix/sender_relay` and runs `postmap` on both files.
- `yum-cron.yum-cron-cfg` edits `/etc/sysconfig/yum-cron` from the `yum-cron:update-behavior:el6` pillar and runs the `yum-cron` service. It does this only when the `osmajorrelease` grain is `6`. The branch for release `7` only reads the `el7` pillar and sets no states.

The `yum-cron` package does not exist on EL8 and later, which ship `dnf-automatic` instead. So the formula does not work on the AlmaLinux 8 and 9 releases that `test.yml` uses. The tests still pass because they only render the states and run them with `mock=True`.

### Formula-specific files

- `README.yum-cron_parms.md`: lists example EL6 and EL7 yum-cron parameter settings.
