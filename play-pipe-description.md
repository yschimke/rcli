`rcli play` on `main` needs a terminal: with its output piped, it writes capability queries and full-screen codes into the pipe. This adds `play --pipe`, which reads no input and writes plain inline frames to standard output, so a document can go through a pipe, into a file, or out as a network response.

```
rcli play --pipe card.rc                        # one frame
curl -s https://…/card.rc | rcli play --pipe /dev/stdin
rcli play --pipe --animate 30 card.rc | …       # 30 seconds, redrawing only changed cells
```

`--cols` and `--rows` set the size, and `--fps`, `--theme` and `--profile` work as they do now (`auto` means standard, since nothing can be probed).

| Weather card, one frame | Animated document, at the start | After 2 seconds |
| --- | --- | --- |
| ![Weather card](https://raw.githubusercontent.com/yschimke/rcli/dd6b51840c8c46da73a8568d1b3e799f5ac590e3/play-pipe-weather.png) | ![Start](https://raw.githubusercontent.com/yschimke/rcli/dd6b51840c8c46da73a8568d1b3e799f5ac590e3/play-pipe-color-start.png) | ![After 2 seconds](https://raw.githubusercontent.com/yschimke/rcli/dd6b51840c8c46da73a8568d1b3e799f5ac590e3/play-pipe-color-2s.png) |

These are the command's own output, read back through `AnsiVirtualTerminal` and drawn with `AnsiToPngRenderer`.

## Since the review

The review was written before `play`, `RcliPlayer` and `EmbeddedRemoteComposeView` landed on `main`, so the branch is reworked on top of them.

1. **Test dependency:** nothing depends on `:rcli-conformance`. Tests use the existing `CliTestFixtures` and `ManualRemoteClock`, and the `.rc` test files are gone.
2. **`show` to `play`:** it is now a mode of the existing `play` command.
3. **`DocumentRenderer` / `InlinePlayer`:** removed rather than kept public. `RcliPlayer.openEmbeddedView` with an inline viewport already does their job, takes any profile, and is what a preview server can use. Playback follows `nextWakeDelayMs`, so a settled document is drawn once and only the one-second `\r` probe continues.
4. **`InlineOutput`:** `interrupted` is `@Volatile` and set before waiting for the lock, so a blocked write can't let later ones through. Text is encoded as UTF-8 explicitly.
5. **Old assumptions:** the #24 note, the missing arcs, paths and bitmaps, and the out-of-memory handling for corrupt files are gone.

## Limits

- The picture must fit in the reader's window, because the cursor can't move up into scrollback.
- The standard profile doesn't apply paint color filters, so tinted icons draw black, as in the weather card. That is the same on `main` and not changed here.

## Testing

`:rcli-app:check` passes (tests, detekt, ktfmt), including 15 tests for this mode: frame pacing, a reader that leaves or stops reading, SIGTERM, and write failures. No rendering code changed, so no conformance change is expected; the full `check` was left to CI.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_017xSuvsQ1yWH47KnGQfbbYG
