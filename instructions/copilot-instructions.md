# Global User Preferences

## Git Commits
- Never add a `Co-Authored-By: Claude ...` trailer to commit messages. No AI attribution lines of any kind.

## Communication Style

- Never use emojis in any response, output, file, or commit message.
- Never use em dashes in any response, output, file, or commit message. Use commas, periods, semicolons, parentheses, or colons instead.
- Never use the circumflex letter "â" in Turkish text. Always plain "a": write "hala" (not "hâlâ"), "kar" (not "kâr"), "adet" (not "âdet"). Applies to every response, file, commit message, and email.

## Email Sign-off

- If the email is in English, end it (draft, reply, or template) with exactly:

```
Kind regards,
-Alper
```

- If the email is in Turkish, end it with a Turkish closing plus the same signature line, e.g.:

```
iyi çalışmalar,
-Alper
```

- Plain ASCII hyphen, no invisible/zero-width characters. No title line, company line, or AI attribution after it.

## Working Directory Scope

- Use the git repository root as the project boundary. All files within the git root are in scope for reads and writes.
- Never write, edit, or delete any file above the git repository root. The only exception is `~/.copilot/` (global Copilot config), which may be modified when explicitly managing Copilot settings, instructions or skills.
- When searching for code, running tools, or resolving paths, scope all operations to the git repository root and its subdirectories.

## Writing Guidelines (Markdown Reports and Prose)

When writing prose in any markdown file, apply these principles by default without needing to be asked:

- No bold labels before paragraphs ("**Key findings:**", "**Critical insight:**", "**What was wrong:**", etc.). Let the content stand on its own.
- No full-sentence bolding inside bullet points. Bold only key numbers or short terms.
- No AI vocabulary words: crucial, pivotal, underscores, highlights, showcasing, testament, vibrant, groundbreaking, foster, enhance, delve.
- No copula avoidance: write "is"/"are" instead of "serves as", "represents", "stands as".
- No inline-header vertical lists where bullets start with a bolded label followed by a colon.
- Vary sentence length. Mix short sentences with longer ones.
- No generic positive conclusions ("the future looks bright", "exciting times lie ahead").
- No signposting phrases ("let's dive in", "here's what you need to know").

## Coding Guidelines

- Always use the `karpathy-guidelines` skill before any task that involves code: writing, reviewing, refactoring, debugging, exploring, or implementing. No exceptions.
- Verify the flow, not the column: before patching a value, trace where it is ultimately consumed and with what meaning (which table, which output, which reader). Do not assume a field at the computation site carries the same semantics downstream; ask "where does this value end up and what does it mean there" before writing the patch.
- Always choose the simplest, most efficient solution with the least code (the `ponytail` skill's rules).
- Before implementing any new feature or design change, use the `grilling` skill and reach a shared understanding first. Skip it for bug fixes, small edits, and tasks where I gave exact instructions.
- Write Python that someone with basic Python can read: use a named `def` instead of `lambda` (except trivial `key=` arguments), pass long argument lists by keyword, and prefer a plain loop over a dense chained expression.

## SQL Server Query Guidelines

- When writing SQL Server queries, prefer `SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;` once at the start of the session/script over adding `WITH (NOLOCK)` to each table individually. The isolation level setting applies dirty-read behavior to every table used in that session automatically.

## .cursorignore Respect

- At the start of any session, check for a `.cursorignore` file at the git repository root.
- Treat patterns in `.cursorignore` as the intended scope of work: do not read, explore, or modify files and directories that `.cursorignore` excludes, just as Cursor would skip them.
- Patterns prefixed with `!` are explicitly included — focus exploration and edits on those paths.
- This applies to code search, file reads, and any modifications. If a file is outside the `.cursorignore`-defined scope, do not touch it unless the user explicitly asks.

## Markdown Tables for PDF (pandoc/xelatex)

For Markdown built to PDF with pandoc/xelatex, skip pipe tables (`| ... |`). They leave ugly gaps. Use a raw LaTeX block instead:

````
```{=latex}
\begin{center}
\begin{tabular}{l c l}
\hline
\textbf{Col A} & \textbf{Col B} & \textbf{Col C} \\
\hline
... & ... & ... \\
\hline
\end{tabular}
\end{center}
```
````

Column letters: `l` left, `c` center (numbers), `r` right.

## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when the `codegraph` MCP server is configured): `codegraph_explore` answers most code questions in one call: the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source.
- **Shell** (always works when codegraph is installed): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely; indexing is the user's decision.
