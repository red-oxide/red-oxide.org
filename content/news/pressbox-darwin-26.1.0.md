+++
title = "pressbox-darwin 26.1.0"
description = "An Apple Watch app, lists that follow the server live, safer offline changes and a built-in demo. Still TestFlight only."
date = 2026-12-20

[taxonomies]
tags = ["pressbox", "pressbox-darwin", "release", "ios", "watchos", "podcasts"]
+++

[pressbox-darwin](@/projects/pressbox-darwin.md) 26.1.0 is tagged. The iPhone app
for [pressbox](/projects/pressbox/) gets an Apple Watch app, follows the server
live, and takes better care of changes made offline.

<!-- more -->

> [!NOTE]
> Like 26.0.0, this release is on TestFlight only, without a public link. It
> isn't on the App Store yet.

## What's new

**Apple Watch.** The iPhone copies the audio of the first three episodes in Up
Next to the watch, and they play there through Bluetooth headphones without the
iPhone, the network or the server. Where you stop and what you finish go back to
the server through the iPhone. The watch can also control what's playing on the
iPhone.

**A demo.** Try the Demo, on the first screen, fills the app with sample feeds
and a podcast, so you can look around without a server.

**Offline changes.** Changes are no longer lost when the server can't take them,
whether its VPN is off, it's restarting, or it signed this device out. They're
kept and sent later. Mark All as Read is kept while offline too, and leaves items
that arrived after the list was shown.

**Playback.** Your position is saved when a call, Siri or an alarm interrupts an
episode, and when headphones disconnect. The app also reopens on the last episode
you played, paused where it stopped.

## With pressbox 26.1.0 on the server

These need the [new server release](@/news/pressbox-26.1.0.md). Older servers work
as before.

- Lists follow the server while the app is open, so what you read, star or queue
  on another device shows up within a second or so.
- Artwork comes from your server, scaled down, instead of from each feed's host.
- Settings lists your signed-in devices and can sign them out.
- Ask for a Feed, in Settings, sends a request to whoever runs the server.

The
[release notes](https://github.com/red-oxide/pressbox-darwin/releases/tag/v26.1.0)
have the full list.

## What it needs

iOS 27, a server running pressbox 26.0.0 or later, and watchOS 27 for the watch
app.

## What's next

An Apple TV app for podcasts and video, CarPlay, new-episode notifications and
per-podcast settings are tracked in
[issues](https://github.com/red-oxide/pressbox-darwin/issues), with iPad and Mac
after that.
