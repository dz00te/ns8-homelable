# ns8-homelable

[Homelable](https://github.com/Pouzor/homelable) maps your home lab: it discovers
hosts and services on the network with nmap and draws them on an interactive,
editable diagram with live status.

This module runs Homelable 3.8.0 as a rootless pod (backend, frontend and the
optional MCP server) on NethServer 8.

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
- **MCP server**: disabled by default, see [MCP server](#mcp-server).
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

## MCP server

The [MCP server](https://github.com/Pouzor/homelable/blob/v3.8.0/README.md)
of Homelable lets AI assistants (Claude Code, local LLM clients) read **and
change** the Homelable inventory: nodes, links, zones, scans, documentation.
Upstream recommends never exposing it to the internet, so the module serves it
only to the client networks you list.

Enable **MCP server** in the Settings page and set:

- **MCP server hostname**: a dedicated host name, different from the Homelable
  one, resolving to the node.
- **Let's Encrypt** and **Force HTTPS** for the MCP host name.
- **Allowed client networks** (required): one network per line, in CIDR
  notation, IPv4 or IPv6. Use the address of the machine where the MCP client
  runs (your PC, a VPN range); other clients are refused by Traefik.

The endpoint is `https://<mcp-hostname>/mcp/` (with the trailing slash), and
the client sends the key in the `X-API-Key` header. The key is never shown in
the web interface: read it as root on the node:

    runagent -m homelable1 grep ^MCP_API_KEY= secrets.env

Example with Claude Code:

    claude mcp add --transport http homelable https://mcp.example.org/mcp/ --header "X-API-Key: <key>"

The key travels in the `X-API-Key` header of every request: in real use keep
**Force HTTPS** enabled, with a valid certificate for the MCP host name, from
Let's Encrypt or uploaded to NethServer (**Settings > TLS certificates**).
Clients that verify the certificate, such as Claude Code and Unsloth Studio,
refuse the self-signed one. Plain HTTP (Force HTTPS disabled) works too, but
the key travels in clear: use it only for tests on a trusted network.

**Regenerate the key** with the **Regenerate key** button, or from the command
line:

    api-cli run module/homelable1/regenerate-mcp-key --data '{}'

The old key stops working at once: configure the clients again with the new
one.

**Disabling** the MCP server removes its route, stops its container and deletes
its keys: enabling it again generates new keys.

**Restore and clone** keep the MCP settings and keys, so the clients keep
working after a restore or a move to another node (a move is a clone). Let's
Encrypt is disabled for the MCP host name too: enable it again. If the clone is
a second, independent instance, regenerate its key, otherwise the same key
opens both.

From the command line, add the MCP fields to the configuration:

    "mcp_enabled": true,
    "mcp_host": "mcp.example.org",
    "mcp_http2https": true,
    "mcp_lets_encrypt": true,
    "mcp_ip_allowlist": ["192.168.1.0/24"]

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
- OIDC login is not included in this version.
- After a restore or a clone, Let's Encrypt is disabled for both host names:
  enable it again from the Settings page.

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

    systemctl --user status homelable.service homelable-backend.service homelable-frontend.service homelable-mcp.service

Container logs go to the journal (`podman logs` is empty for rootless
containers). As root:

    journalctl _UID=$(id -u homelable1) -t homelable-backend --no-pager
    journalctl _UID=$(id -u homelable1) -t homelable-mcp --no-pager

## Running tests locally

This module uses the NS8 standard testing infrastructure. For instructions on
how to run the test suite locally, refer to the
[Running tests locally](https://github.com/NethServer/ns8-github-actions/blob/v1/README.md#running-tests-locally)
section of the ns8-github-actions README.

## Documentation

- [Homelable GitHub](https://github.com/Pouzor/homelable)
- [Homelable installation guide](https://github.com/Pouzor/homelable/blob/v3.8.0/INSTALLATION.md)
