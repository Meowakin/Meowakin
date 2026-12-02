# Profile repository context

*Public-safe. This file contains nothing personal and may live in `Meowakin/Meowakin`.*

---

## What this repository is

`Meowakin/Meowakin` renders as the GitHub profile README — the first thing anyone sees when they arrive from a job posting, a conversation, or a link in another repository. It is a shop window, not a notebook.

It is maintained **pseudonymously by deliberate choice.** The handle is not connected to a real name anywhere in this repository, and that is intentional rather than incidental.

---

## Positioning

An observability practitioner with a decade in production monitoring, moving from the operator side of the discipline toward instrumentation design.

The argument the profile makes, in order:

1. Aggregate metrics conceal the problems that matter. A pre-aggregated number cannot answer a question nobody anticipated.
2. That is what makes the model Honeycomb argues for compelling — wide events, high cardinality treated as a feature rather than a cost, the core analysis loop as the actual unit of work.
3. Observability is the ability to answer questions you did not plan for, without shipping new code to answer them.
4. The through-line: **developer intent should stay legible all the way into production.**

That last line is the thesis. Everything else on the profile is in service of it.

---

## Voice

Understated, specific, first person. Short paragraphs. The reader is technical and busy.

**Avoid:** badge walls, language logo grids, GitHub stats and streak widgets, trophy cards, visitor counters, animated typing SVGs, emoji section headers, "👋 Hi, I'm…". These read as decoration to a technical audience and crowd out the only thing on the page that matters — having a point of view.

**Prefer:** a concrete detail over an adjective. A specific failure mode explained in one sentence does more than a paragraph of claims about expertise.

**Claim only what can be defended under questioning.** Where a project is still being understood, say so in the present tense — "a testbed I'm using to…" rather than language implying mastery. This is a standing rule, not a temporary hedge.

---

## Public repositories

**`homelab`** — a containerized Ansible control node and the infrastructure it configures. Runs an OTel Collector exporting to Honeycomb. Hand-built.

**`idle-dps`** — an idle simulation used as an OpenTelemetry instrumentation testbed: traces, metrics and logs over OTLP, wide-event span design, sampling and cardinality policy recorded as repository standards. A second version is planned around multiple interacting services, with emergent behaviour as the point — a system designed to produce unanticipated states is the clearest possible demonstration of why unplanned questions need answering.

---

## What never belongs here

This repository is public and indexed. The following stay out, without exception:

- Real name
- Phone number, email address, street address
- Resume content of any kind
- Employer names, customer names, or figures drawn from a former employer's environment
- Job-search status, target roles, salary expectations, application activity
- Certification details tied to an identifiable person
- Anything copied from the private `notes` repository

**A pre-commit hook enforces this mechanically.** Instructions in a file are a soft constraint; the hook is the control. If a commit is refused, the correct response is to remove the content — not to bypass the hook.

---

## How material reaches this repository

Progress in the private `notes` repository and in `homelab` is often relevant here. It does **not** flow here automatically.

**Nothing is ever synced from private to public.** When something becomes worth showing, it is rewritten by hand for a public audience. That rewrite is the privacy control: it forces a deliberate decision about every sentence that crosses the boundary.

In practice the profile changes rarely — when a project reaches a milestone, or a certification lands. There is no pipeline to build and none should be built.
