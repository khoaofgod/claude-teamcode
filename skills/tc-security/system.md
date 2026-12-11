# System security (servers, networks, containers)

Use this when you set up or change where the product runs. Changing secrets, DNS, billing or paid services is the user's decision: prepare the change, then ask.

## Access to servers
- SSH with keys only. No password login, no root login.
- Each person and each service has its own account with the least rights it needs.
- Admin panels and database tools sit behind extra protection: a VPN, an IP allow-list or a second login step.
- Remove access as soon as it's no longer needed.

## Network
- The firewall blocks everything by default. Open only 80 and 443 to the world, and SSH to known addresses.
- Databases, caches and queues are never reachable from the public internet.
- TLS everywhere, with automatic certificate renewal. Redirect HTTP to HTTPS.
- Put a CDN or WAF in front of public sites when the product has one, with rate limits on login and API routes.

## Secrets
- Secrets live in a secret manager or in environment files that only the service account can read (`chmod 600`). Never in the repo or in images.
- Different secrets for each environment. Production secrets never go to development machines.
- CI secrets are masked, and limited to the jobs and branches that need them.
- Rotate a secret when someone with access leaves or when it may have leaked.

## Updates
- Turn on automatic security updates for the operating system.
- Use a tool that opens update requests for packages (Dependabot, Renovate), and take security updates quickly.
- Pin base images and package versions, so builds are repeatable.

## Containers
- Run as a non-root user. Use a small base image. Give the container a read-only file system where possible.
- One process per container, with a health check.
- No secrets in the image or in build arguments.
- Scan images for high and critical findings before release.

## Data
- Automatic backups of every database, encrypted, kept in a second place.
- Test a restore on a schedule. A backup that was never restored is only a hope.
- Encrypt disks and database storage. Encrypt very sensitive fields in the app as well.
- Write down how long each kind of data is kept, and delete it on time.

## Watching
- Collect logs in one place, away from the servers that write them.
- Alert on signs of attack or failure: many failed logins, a jump in errors or in 403 and 404 responses, new admin accounts, disk or memory almost full.
- Keep audit logs long enough for the product's legal needs.

## Environments
- Development, staging and production are separate, with separate data and secrets.
- Real user data doesn't go to development or staging unless personal details are removed.

## If something goes wrong
1. Contain it: block the access, take the service offline if needed.
2. Tell the user at once.
3. Rotate every secret that could be affected (with the user's yes).
4. Find out what was reached, from the logs.
5. Fix the cause, then write down what happened and what now prevents it.
