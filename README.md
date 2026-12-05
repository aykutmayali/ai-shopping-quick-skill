![AI Shopping Quick Skill — a free 12-point listing check](assets/header.png)

# AI Shopping Quick Skill

A free, open Agent Skill that runs a **12-point readiness check on one product listing**, so you can see whether AI shopping assistants have what they need to describe your product correctly.

Paste a listing from Etsy, Shopify, WooCommerce or any other shop. Get back a score, the evidence for each point, the top three fixes, and a list of facts only you can confirm.

- Plain Markdown. No scripts, no network access, no accounts.
- Works in **Claude Code, Codex, Cursor** and Claude.ai (Skills).
- Never invents facts, barcodes, reviews or sales claims.
- MIT licensed.

> Independent tool. Not affiliated with or endorsed by OpenAI, Google, Microsoft, Perplexity, Anthropic, Shopify, Etsy or WooCommerce. It makes no promise of rankings, traffic, sales or orders placed by AI agents. Each platform decides what it shows.

## What it checks

| # | Point |
|---|---|
| 1 | Title says what it is (type + material + size + colour) |
| 2 | Brand is your brand |
| 3 | Category attributes filled |
| 4 | Specs written as text, with units |
| 5 | Real variants (own price, stock, SKU, image) |
| 6 | Real identifiers only. No invented barcodes |
| 7 | No prices or stock claims in text |
| 8 | Shipping facts stated |
| 9 | Return policy stated, same number everywhere |
| 10 | Contact page published |
| 11 | Alt text on images |
| 12 | FAQ answers real questions |

Each point is marked ✓ pass, ~ partial, ✗ fail, or ? unknown (not in what you pasted). The score counts ✓ only. 10 to 12 means solid basics, 6 to 9 means fix the gaps this week, 0 to 5 means start with points 1, 7, 8 and 9.

See [`examples/sample-listing.md`](examples/sample-listing.md) and [`examples/sample-output.md`](examples/sample-output.md).

## Install

The skill is the folder [`skills/ai-shopping-quick-skill`](skills/ai-shopping-quick-skill). It follows the open [Agent Skills format](https://agentskills.io/specification): a folder with a `SKILL.md` file. Each tool reads it from its own skills directory.

### Option A: the install script (macOS, Linux, WSL, Git Bash)

```bash
git clone https://github.com/aykutmayali/ai-shopping-quick-skill.git
cd ai-shopping-quick-skill
./install.sh --agent claude --dry-run   # preview first
./install.sh --agent claude             # Claude Code
./install.sh --agent agents             # Codex and Cursor (both read .agents/skills)
./install.sh --agent cursor             # Cursor only (.cursor/skills)
```

Add `--project /path/to/project` to install into one project instead of your user account. The script only copies files and never overwrites an existing skill unless you add `--force`. Install for the tools you actually use. Installing for several can list the same skill twice.

### Option B: copy the folder by hand

| Tool | Copy `skills/ai-shopping-quick-skill` into |
|---|---|
| Claude Code | `~/.claude/skills/` for all projects, or `.claude/skills/` in one project |
| Codex | `~/.agents/skills/` for all projects, or `.agents/skills/` in one repository |
| Cursor | `~/.cursor/skills/` or `.cursor/skills/` (Cursor also reads `.agents/skills/`) |
| Windows (PowerShell) | `Copy-Item -Recurse skills\ai-shopping-quick-skill $HOME\.claude\skills\` (use `.agents\skills` or `.cursor\skills` for the other tools) |

Restart the session afterwards.

### Option C: Claude.ai

Zip the `ai-shopping-quick-skill` folder (the folder itself at the top level of the zip) and upload it under **Customize > Skills**. Skills in Claude.ai need code execution turned on and depend on your plan, so check Anthropic's current help pages.

### Option D: the skills CLI

```bash
npx skills add aykutmayali/ai-shopping-quick-skill
```

Read any skill's files before you install it. That is good practice for every skill you download.

### No skills support?

Paste the contents of [`SKILL.md`](skills/ai-shopping-quick-skill/SKILL.md) at the top of a chat, then paste your listing. It still works as a prompt.

## Use it

Ask your assistant things like:

- "Check this listing for AI shopping readiness" and paste the listing text.
- "Score my Etsy listing with the AI Shopping Quick Skill."
- "What should I fix first on this Shopify product page?"

Paste the real text. The skill cannot see your admin, and it will mark anything you did not paste as unknown instead of guessing.

## What this free skill does not do

- It checks one listing at a time. It does not read a whole catalog.
- It does not rewrite your listing, fill your fields or touch your store.
- It does not check your policies pages, structured data or AI crawler settings.

## Want the full set?

This free skill checks one listing at a time. The **[Shopify Catalog & Product-Data Skill Set](https://aykutmayali.gumroad.com/l/shopify-catalog-product-data-skill-set)** ($12) runs on a Shopify product CSV export and checks a whole catalog for Catalog eligibility, variants, barcodes and Google & YouTube sync readiness. Read-only by default.

The **[Product Photo & Attribute Skill Set](https://aykutmayali.gumroad.com/l/product-photo-attribute-skill-set)** ($9) audits product photos, alt text, image links and attributes (color, size, material, GTIN) across Shopify, WooCommerce, Etsy and product feeds.

A printable companion is also free: the **[AI Shopping Quick Check](https://aykutmayali.gumroad.com/l/ai-shopping-quick-check)** (2-page checklist for Etsy and Shopify).

All products and services: [https://aykutmayali.github.io](https://aykutmayali.github.io)

## Contributing

Issues and pull requests are welcome, especially fixes to the 12-point wording or platform notes. Keep changes honest: no ranking promises and no invented facts. Do not add scripts that need network access or credentials.

## License

[MIT](LICENSE) © 2026 Aykut Mayali
