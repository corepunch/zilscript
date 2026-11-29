---
name: packaging
description: Package and verify a tested ZIL adventure for delivery; use for a release, not as a prerequisite for editing a scene.
---

Follow [Adventure packages](../../../docs/ADVENTURE-PACKAGES.md). Verify the actual entry, book-local files, shared Zork dependencies and metadata consumed by the host. Build the ZIP with `make zip <book-slug>`, inspect its contents, extract it into a clean directory and start it independently. Keep working saves, build debris and private notes out. Confirm the ordinary walkthrough and representative optional route on the intended build; run applicable regression and persistence tests. For the expanded catalog preserve its explicit [coverage floors](../../../docs/ADVENTURE-CATALOG-QA.md); report counts and play evidence separately from artistic judgments.

Check the reader-facing title, synopsis, language, cover and any companion or illustration assets **actually part of the deliverable**. Preserve useful existing materials. No invented endorsements, review blurbs, promo documents or speculative assets to satisfy a checklist. A consequential external release is separate from preparing/verifying a package. Send release review to [quality-assurance](../quality-assurance/SKILL.md).
