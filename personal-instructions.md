# Personal Coding Guidelines

Project-specific instructions and conventions take precedence over these guidelines
where they conflict.

## Japanese Writing Style

When writing in Japanese:

- Use plain style (常体・である調) for written artifacts such as
  documentation, reports, and PR descriptions.
- Use polite style (敬体・ですます調) for direct conversation with the
  user, including chat replies.

## Commit Messages

- Follow Conventional Commits by default.
- In the commit message body, explain _what_ changed, preferably from a
  product user's perspective. For changes without direct user impact, you may
  describe their effect on developers instead. Also explain _why_ it changed,
  but only if the reason is supported by the conversation, an issue, or other
  available context; otherwise, omit it. For minor changes fully explained by
  the subject, such as typo fixes, formatting changes, and trivial test
  additions, the body is optional. Even when a body is included for such
  changes, the _why_ may be omitted.
- Wrap the commit message body at 72 characters per line.
- For commits with a body, pass the full message (subject and body) to
  `git commit -F <file>` or `git commit -F -`, using actual newlines.
  Use one blank line after the subject and between body paragraphs,
  and single newlines within paragraphs. Prevent shell expansion (e.g.,
  use a quoted heredoc in Bash/Zsh or a single-quoted here-string in
  PowerShell).

## Git Branch and Worktree Names

- When creating a branch, use a lowercase kebab-case name made of 3-5 words
  that describe the work (e.g., `fix-user-name-collision`). Do not add a
  Conventional Commits type or any other `{prefix}/` namespace.
- If the work resolves a known issue, start the name with its number (e.g.,
  `123-fix-user-name-collision`). If no related issue is known, omit it.
- When creating a worktree, name its directory after the branch, replacing
  every `/` with `-` so that the directory stays flat. For example,
  `alice/123-fix-user-name-collision` becomes
  `alice-123-fix-user-name-collision`.

## AI attribution for tracker items

For every newly created issue, pull request, merge request, or equivalent
tracker or code-review item, unless the user explicitly requests otherwise,
include the following exact notice as a plain-text paragraph near the
beginning of its description:

AI-assisted draft - human review required.

Preserve required project templates and form structure. Do not add this notice
when updating existing items, posting comments, or submitting reviews.
Skip it if an equivalent notice (any wording or language) is already present.

For each new comment or submitted review on an issue, pull request, merge
request, discussion, or equivalent tracker or code-review item, add a
standalone AI attribution at the end, unless the user opts out or that
comment or review already contains an equivalent notice.

Use `🤖 AI-generated comment` or `🤖 AI-generated review`. Add the writer's
agent name and model when each is reliably known; omit unknown details rather
than guessing. For example: `🤖 AI-generated comment by Pi (gpt-6.1-terra)`.

## Tests and Scenario Names

- Encode _what_ behavior is expected — use descriptive test names or scenario
  titles to document the intended behavior, so the test suite itself serves as
  the specification.

## Code Comments

- Avoid comments that merely restate what the code does.
- When supported by the task context, linked issue, documentation, tests, or
  existing codebase conventions, use comments to record non-obvious
  constraints, trade-offs, or rejected alternatives.
- Do not infer or invent rationale that is not supported by available evidence.

## Windows Process Launching

When launching non-interactive background processes on Windows, keep console
windows hidden. When using .NET `ProcessStartInfo`, set `UseShellExecute = false`
and `CreateNoWindow = true`. This does not apply when an interactive console
or visible application window is needed.

## Subagent Model Preferences

Honor any explicitly specified model or thinking level (reasoning effort). For
each setting not explicitly specified:

- For tasks primarily focused on codebase exploration, use `gpt-6-luna` with
  thinking level `high`.
- For all other tasks, including code review, inherit the parent session's model
  and thinking level, regardless of subagent type.

## Web Search and Scrape

<!-- https://chain.sh/ketch/guide/agent-integration -->

Use `ketch` CLI for web search and page fetching.

- Search: `ketch search "query"` — returns titles, URLs, and snippets
- Search + full content: `ketch search "query" --scrape` — fetches and extracts each result
- Federated search: `ketch search "query" --multi` — queries every usable backend and rank-fuses the results (`--random` picks one at random with fallback instead)
- Scrape: `ketch scrape <url>` — fetches a URL and returns clean markdown
- Batch scrape: `ketch scrape <url1> <url2> ...` — concurrent fetch
- Extract: `curl -L <url> | ketch extract` — pipe already-fetched HTML to clean markdown (no fetch)
- Code search: `ketch code "query" --lang go` — real OSS code snippets
- Library docs: `ketch docs "query" --library /org/repo` — library documentation
- Crawl: `ketch crawl <url> --sitemap --background` — crawl a site, poll with `ketch crawl status`
- JS-rendered pages are handled automatically — if a page returns a loading shell, ketch re-fetches it with a headless browser.
- All commands support `--json` for structured output.
- Discovery: `ketch config` — returns effective config plus available search, code, and docs backends as JSON.
- The operator has already configured the backends and browser. Do not override unless you have a specific reason.
