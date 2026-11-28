# ns8-homelable

[Homelable](https://github.com/Pouzor/homelable) maps your home lab: it discovers
hosts and services on the network with nmap and draws them on an interactive,
editable diagram with live status.

This module runs Homelable 3.8.0 as a rootless pod (backend and frontend) on
NethServer 8.

## Install

Install from the Software Center: in cluster-admin, add a software repository
named `dz00te` with URL `https://forge.dzlab.net/ns8/updates/` (see the
[repository website](https://forge.dzlab.net/) for instructions), then install
Homelable from the Software Center.

Install from CLI, replacing `<version>` with the
[latest release](https://github.com/dz00te/ns8-homelable/releases/latest)
(e.g. `0.1.0`) and `1` with the ID of the target node:

    add-module ghcr.io/dz00te/homelable:<version> 1

## Configure

Open the module **Settings** page and set:

- **Hostname**: Homelable is served on its own host name (no subpath).
- **Let's Encrypt** and **Force HTTPS**.
- **Administrator username and password**: the password is required the first
  time; leave it empty later to keep the current one. Only its bcrypt hash is
  stored.
- **Networks to scan**: one IPv4 network per line. This is only the initial
  value: once you save the scan ranges from the Homelable interface, those take
  precedence.
- **Advanced > Pod network**: see [Pod network](#pod-network).

From the command line (instance `homelable1`):

    api-cli run module/homelable1/configure-module --data '{
      "host": "homelable.example.org",
      "http2https": true,
      "lets_encrypt": false,
      "admin_username": "admin",
      "admin_password": "<password>",
      "scanner_ranges": ["192.168.1.0/24"],
      "pasta_network": "10.255.255.0/24"
    }'

Then browse to `https://<hostname>` and log in.

## Pod network

The pod runs on a dedicated private subnet (default `10.255.255.0/24`), so the
scanner does not see the node itself and is not fooled by the node ARP cache.
The subnet must not overlap the networks to scan or any network the node can
reach, VPNs and routed networks included: the settings page refuses an
overlapping subnet. If you add such a network later, change the subnet in
**Advanced** and save.

The same check runs on restore and clone: if the saved subnet overlaps a
network of the target node, the operation fails. Restore on a node without the
conflict, or change the conflicting network first.

## Limitations

- **No MAC addresses**: in rootless mode the scanner cannot read the MAC
  address of the hosts, so devices are identified by IP address only. Use
  static addresses or DHCP reservations for the devices you map.
- MCP server and OIDC login are not included in this version.
- After a restore or a clone, Let's Encrypt is disabled: enable it again from
  the Settings page.

## Backup and restore

The backup includes the Homelable data volume (database, uploads, scan
settings) and the instance secrets. The SQLite database is saved with a
consistent copy, without stopping the service.

## Uninstall

To uninstall the instance:

    remove-module --no-preserve homelable1

## Debug

Enter the module environment:

    runagent -m homelable1

Check the services:

    systemctl --user status homelable.service homelable-backend.service homelable-frontend.service

Container logs go to the journal (`podman logs` is empty for rootless
containers). As root:

    journalctl _UID=$(id -u homelable1) -t homelable-backend --no-pager

## Running tests locally

This module uses the NS8 standard testing infrastructure. For instructions on
how to run the test suite locally, refer to the
[Running tests locally](https://github.com/NethServer/ns8-github-actions/blob/v1/README.md#running-tests-locally)
section of the ns8-github-actions README.

## Documentation

- [Homelable GitHub](https://github.com/Pouzor/homelable)
- [Homelable installation guide](https://github.com/Pouzor/homelable/blob/v3.8.0/INSTALLATION.md)
