# Mail config as code

Shared mailboxes and aliases for Hall and Host.

Apply path:

1. Stalwart is running and the management API is reachable (after first boot).
2. Confirm `flungo/stalwart` resource names (`terraform/modules/stalwart`).
3. `terraform apply` in `terraform/envs/prod` **only after** DNS/VPS exist and TODOs are cleared.

Passwords for shared mailboxes live in the password manager. Grant access to named staff; do not share a single password in chat.

When offering this stack to another client, copy `terraform/envs/prod`, change `domain`, mailbox list, and sender subdomains. Do not reuse Hall and Host DKIM keys or Brevo credentials.
