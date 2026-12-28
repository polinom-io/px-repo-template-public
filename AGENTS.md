# <repo-name>

<One line: what this repo is and who uses it.>

## 1. Shared context

1.1 Polinom.io rules are synced into `.ai/` and edited centrally, not here; `project-overview.md` and `business-rules.md` are owned by this repo and never overwritten by the sync. Load them lazily:

1.1.1 `.ai/global.md`: always loaded; read it first if your harness has not.

1.1.2 `.ai/engineering/development-workflow.md`: always loaded; read it first if your harness has not.

1.1.3 `.ai/data-protection.md`: before handling personal or client data, choosing what goes into a prompt, or automating a browser.

1.1.4 `.ai/engineering/architecture.md`: before designing or reviewing the structure of a product, API, mobile app or AI feature (AI agents: `ai-agents.md`).

1.1.5 `.ai/engineering/ai-agents.md`: before building, configuring or running an AI agent, adding a RAG index, proposing a learning for shared context, or running an agent above level 2 (section 6, autonomy).

1.1.6 `.ai/engineering/ai-delegation.md`: before choosing a model, spawning subagents or handing work to another model or harness.

1.1.7 `.ai/engineering/authentication.md`: before building sign-in, account recovery, passwords, sessions or admin access.

1.1.8 `.ai/engineering/coding-standards.md`: before writing or reviewing code in any stack (secrets, dependencies, input and logging, design tokens, lint and format).

1.1.9 `.ai/engineering/testing-guidelines.md`: before writing tests or a PR test plan.

1.1.10 `.ai/engineering/security-baseline.md`: before touching auth, secrets, dependencies, CI permissions or personal data.

1.1.11 `.ai/project-overview.md`: before planning, scoping or explaining work in this repo.

1.1.12 `.ai/business-rules.md`: before changing domain logic, data models or validations.

1.1.13 `.ai/engineering/tech-stacks/tech-stacks.md`, then the stack files present in that folder: before writing or reviewing code.

1.1.14 `.ai/engineering/ux-ui.md`: before designing or changing screens, flows, UI copy, accessibility or analytics events.

1.1.15 `.ai/glossary.md`: before translating or writing Spanish and English text with legal, tax or product terms.

1.1.16 `.ai/brand.md`: before customer-facing text, documents or visual design.

1.1.17 `.ai/engineering/cloud-providers/aws-guidance.md`: before AWS work.

1.1.18 `.ai/company-public.md`: before describing Polinom.io publicly.

## 2. Agent autonomy

2.1 Highest autonomy level allowed in a new repo: level 2 (approved flow: a human approves each output before it is used). Raise it only once the repo has a staging environment and its gates (tests, SAST and the dependency scan) pass. Declare every agent and its level in the "Agents and autonomy" table of `.ai/project-overview.md`. The levels and their limits are in `.ai/engineering/ai-agents.md`, section 6.

## 3. Commands

3.1 Defaults for Node (pnpm); replace per stack.

3.1.1 Install: `pnpm install --frozen-lockfile`

3.1.2 Test: `pnpm test`

3.1.3 Lint: `pnpm lint`

## 4. Architecture

4.1 <3–10 lines: main folders and what calls what.>

## 5. Rules

5.1 <Only what differs from the company defaults.>
