# Uninstall

Send your GrokBot:

```
Uninstall GrokBot Unleashed. Show me everything you'll remove first and wait for my ok.
```

It should list and then (after your ok) remove:

1. **Skills**: `ask-model`, `council`, `build-team`, `learn-from-video`, plus any skills it learned from videos (it asks about these separately, since you may want to keep them).
2. **CLI tools** (only the ones Unleashed installed):
   ```bash
   npm uninstall -g @openai/codex
   npm uninstall -g @google/gemini-cli
   # Claude Code: remove ~/.local/bin/claude and ~/.local/share/claude (native install)
   # or: npm uninstall -g @anthropic-ai/claude-code
   ```
3. **Sign-ins**: `codex logout`. For Claude and Gemini, sign out of their sessions or delete their config folders (`~/.claude`, `~/.gemini`) after your ok.
4. **Folder**: `~/unleashed/`. Your GrokBot moves it to `~/unleashed-removed-<date>/` first and deletes only after you confirm.
5. **Teams**: bots created by `build-team` are **not** removed automatically. Your GrokBot lists them and asks about each one.

Also revoke API keys you created for this, in each company's dashboard.
