<!-- claude-projects-attribution: {"github_login":"yschimke"} -->
_Requested by **Yuri** · [project thread](https://claude.ai/code/project/chan_01AbV5nHKM4LiPFxcCFmp12x?thread=cmsg_01AbV5nHKM4LiPFxcCFmp12xP2918gVfhtBpuvABNW1HwY)_

Upstream prints a document's debug messages to `System.out`. For a document that has them, `rcli stream` mixed lines such as `Debug message :  color  -1.0` into its JSON lines, which breaks a client's parser, and `render` and `inspect` printed them into their own output.

These commands now send those messages to standard error while they load and draw. `stream --socket` does the same.

A program that runs `rcli stream` with standard error on a pipe should read or redirect it, because a full pipe would stall the session.

Interactive `play` and `demo` are unchanged: they already discard this output.

## Testing

`:rcli-app:check` passes, with new tests that `stream`, `render` and `inspect` keep the messages off standard output and that they do reach standard error. Nothing that draws has changed, so there are no screenshots, and no conformance change is expected.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_017xSuvsQ1yWH47KnGQfbbYG
