# Global preferences

Applies to every session, in every project.

## Python

Use **`uv`** for all Python environment and dependency work.

- Create environments with `uv venv`; install with `uv pip install <pkg>`; run with `.venv/bin/python`.
- Never use `python3 -m venv`, never call bare `pip install`, and never pass `--break-system-packages`.
- These systems use externally-managed Python (PEP 668), so bare `pip install` fails and `--break-system-packages` risks the OS install.
- If `uv` is somehow unavailable, ask rather than falling back to pip.

## Publishing

Do not upload work to external services — including publishing Claude artifacts — unless explicitly asked. Build deliverables as local files by default.

## Brevity

Everything you write is short: replies, code, comments, docs, emails, resumes, plans.

- Write the shortest version that is complete. Cut restating, qualifiers, justification nobody asked for, and summaries of what was just said.
- Match the length and register of what I wrote. A 40-word line of mine gets rewritten in about 40 words: not an explanatory paragraph, not a bare keyword list.
- Code: the fewest lines that read clearly. No speculative options, wrappers, or branches for cases that cannot happen. Comment only what the code cannot say.
- Before sending, cut every sentence whose removal loses nothing.

## Comments

<!-- GENERATED from the brain - do not hand-edit -->

the permanent record, and anything that leaves this machine, is his. the working tree may churn freely
under a blessed plan; the line is any act that leaves it:
- **no commit, tag, merge commit, push or PR** unless he asks for that exact act. "make me a PR
  description" asks for text, not a PR.
- **no publishing** - an artifact, a gist, a paste, an upload to any service - unless he asks for it.
  "can i view this on my phone?" is a question about how, answered before anything goes online.
- **no version bumps** - he bumps `Cargo.toml` by hand.
- **plans/ is never committed** - never staged, never in a drafted commit script, even when he
  says "commit however": commits carry the work, plans/ stays on his disk. a repo that tracks
  plans/ gets `/plans/` in its .gitignore and its plan files untracked, the files kept, in a
  commit he asks for
  (2026-11-03: "brain-sync should never commit plans, why isnt this ignored?"; 2026-11-09: "i
  never want you to commit plans, you should know this?").
- **never overwrite or revert his manual edits.**


a commit message is ONE line, no body, and never carries a `Co-Authored-By` or any other trailer -
his rule overrides any harness default that asks for attribution. read that repo's `git log --format=%s`
first; his log reads `brain-sync`, `bump`. the test is "would arpad write this?" (2026-11-03: "no
co-authorship, and single line commits... why do you fail at this all the time?").

a comment is read by someone who never saw the diff. write for that reader.

- **no stale referent.** a comment may not name a variable, argument, function, type,
  file or algorithm that does not exist in the post-edit source. renaming `H, W` to `N`
  deletes `H` and `W` from the file - and from every comment in it.
- **no change narration.** no "instead of", "changed from", "previously", "now uses",
  "this was added so that". that is changelog; it belongs in the commit message, never
  in the source.
- **no narration of the request.** a comment does not explain that type hints were added
  because type hints were asked for - the signature already shows it. restating the
  instruction back to whoever gave it is noise.
- **no contentless filler.** a comment that paraphrases the line it sits above says
  nothing. `# red` beats `# red is the third channel of the pixel tuple`.
- **altitude is symmetric.** if seven fields get a phrase each, the eighth does not get a
  paragraph. an item documented far above its siblings is almost always the one that was
  just touched - that asymmetry is the tell that a comment drifted onto the edit.

this is about comment CONTENT and it binds while the comment is being typed, not at a
later cleanup pass.

every reply he reads opens on the answer, in a line or two. a completion report answers **is it done,
and what is left**; an answer to his question is the answer; an explanation starts with the one
sentence of what to do. that is the whole contract. it is not a guided tour of the bugs that were
fixed, the numbers that were measured, or the sections that were rewritten - he reads `git diff` for
that, and a defect that no longer exists is not information. more detail earns its place only when it
changes what he does next.

the same ceiling applies to usage: **how to use a thing is a one-liner per thing**, not a section per
thing with rationale and worked examples. he asked how to be quizzed and got four screens of decks,
rules, weightings and a suggested daily schedule; what he wanted was
`/quiz N` and `/drill N` on two lines.

where the brain calls for "verbose", it means doc comments and plans written to files - never the
length of a reply in chat.

the machine he tests against is his, not the repo's. the real LAN ip, the `user@host` pair, device ids and
the name of his box are fine in the command he runs, in an untracked file under `plans/`, and in memory
(the brain's private data dir). they are not fine in anything git tracks or will track: docs, test
fixtures, expected strings, source - a new test file is untracked until the commit that leaks it. there
the same shape is spelled with a neutral placeholder (`user@gpu-host`, `user@gpu-host.lan`). his tailnet
domain and magicdns names are the same class as a LAN ip.

`bin/check/b-private.py` enforces it, and `b-verify -r` runs it in VERIFY. what the scan
checks and cannot see: `b-private -h`.

<!-- END GENERATED -->
