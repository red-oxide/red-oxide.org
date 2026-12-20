+++
title = "pressbox 26.1.0"
description = "Live updates for every client, a container image for running pressbox without NixOS, cached artwork and WebSub. Take a backup before upgrading."
date = 2026-12-20

[taxonomies]
tags = ["pressbox", "release", "nixos", "containers", "rss", "podcasts"]
+++

[pressbox](/projects/pressbox/) 26.1.0 is out. Clients now follow the server
live instead of polling it, the server no longer needs NixOS, and there's a new
site with a guide at [pressbox.red-oxide.org](https://pressbox.red-oxide.org).

<!-- more -->

> [!IMPORTANT]
> Run `sudo pressboxctl backup` before upgrading. The database is upgraded when
> 26.1.0 first starts, and 26.0.0 can't open it after that, so going back means
> restoring the backup.

## Upgrading

- **Flakes:** drop any `pressbox.inputs.*.follows`, including the
  `inputs.nixpkgs.follows` from the
  [26.0.0 post](@/news/pressbox-26.0.0.md). pressbox pins its own inputs now, so
  there's nothing to follow.
- **Pages on the server itself:** articles, chapters and transcripts on the
  server's own addresses, public ones included, are no longer fetched. If a feed
  links to pages on the same machine, set `fetchPrivateAddresses = true`.
- **Pairing:** listing or denying pairing requests over the API takes an admin.
  Anyone can still approve a code they know, and `pressboxctl` works as before.

The [server docs](https://pressbox.red-oxide.org/reference/server/) explain how
to restore a backup.

## What's new

**Live updates.** The server tells connected clients when something changes, and
they ask only for what did. Read something on your phone, and the list on your
desktop follows within a second or so. Changes made offline carry the time they
were made, so a device coming back online doesn't undo newer ones.

**Running it without NixOS.** There's a container image for x86_64 and aarch64,
`ghcr.io/red-oxide/pressbox`, along with a systemd unit, a Quadlet and a compose
file to copy. The [manual](https://pressbox.red-oxide.org/reference/manual/)
covers all of them, and every key in `pressbox.toml`.

**Artwork.** The server fetches feed and episode artwork once, scales it down
and keeps it, so clients don't each download full-size images from every
podcast's host.

**WebSub.** Feeds that have a hub arrive within seconds. This is off unless you
set `publicUrl`, as the hub has to be able to reach your server from the
internet.

**Devices and feed requests.** Clients can list where you're signed in and sign
a device out, and ask for a feed to be added. `pressboxctl requests` prints the
requests as configuration to paste.

**Terminal and desktop clients.** Both have the live updates, the device list
and feed requests. The desktop client also shows artwork, and signing out of it
now revokes its token on the server.

**Fixes.** `fullText` works under the NixOS module again; the service's sandbox
had been blocking it. Items with no id, link or title no longer keep coming back
as unread.

There are security changes too, mostly to pairing and to which addresses the
server will fetch from. The
[release notes](https://github.com/red-oxide/pressbox/releases/tag/v26.1.0) have
the full list.

## Getting it

With Nix, pin the flake to the release:

```nix
{
  inputs.pressbox.url = "github:red-oxide/pressbox/v26.1.0";
}
```

Or pull the image:

```sh
podman pull ghcr.io/red-oxide/pressbox:26.1.0
```

If you're new to pressbox, start with the
[guide](https://pressbox.red-oxide.org/guide/).

## The apps

The iPhone app has a release to go with this one: [pressbox-darwin
26.1.0](@/news/pressbox-darwin-26.1.0.md). The [Android
app](@/projects/pressbox-android.md) supports the new server features as well,
but doesn't have a release yet.

## What's next

More of Podcasting 2.0, mute rules, feed categories and saving a link to read
later are all tracked in
[issues](https://github.com/red-oxide/pressbox/issues).
