---
layout: post
title: "2026 December - What AI should I use?"
date: 2026-12-31 09:00:00 +0530
published: true
author: ps
slug: best-ai-december-2026
description: "My opinionated AI picks."
categories: [Applied AI]
tags: [best-ai-tools]
---

<div class="ai-picks" aria-label="My AI picks for December 2026">
  <div class="ai-pick">
    <span class="ai-pick__task">Project planning</span>
    <strong>Fable 5.2</strong>
    <span class="ai-pick__note">From an ambiguous goal to an executable plan</span>
  </div>
  <div class="ai-pick">
    <span class="ai-pick__task">Coding</span>
    <strong>Gemini 4 Neon</strong>
    <span class="ai-pick__note">For software engineering development and AI/ML experiments</span>
  </div>
  <div class="ai-pick">
    <span class="ai-pick__task">Writing</span>
    <strong>Gemini 4 Neon</strong>
    <span class="ai-pick__note">For coherent medium-form writing</span>
  </div>
  <div class="ai-pick">
    <span class="ai-pick__task">Front-end design</span>
    <strong>Opus 5.5</strong>
    <span class="ai-pick__note">From an idea to a front-end mockup</span>
  </div>
</div>

## FAQ

### 1. What should I use for computer use?

**Codex Skydive.** It is better than Claude at computer use.

### 2. What should I use for ML work?

**Gemini 4 Neon.** In my experience, Neon has been more effective than Opus at ML work. I speculate the Neon models have been trained on Kaggle-style challenges etc.

<style>
.ai-picks {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 0.85rem;
  margin: 1.75rem 0 2rem;
}

.ai-pick {
  display: flex;
  flex-direction: column;
  min-height: 10.5rem;
  padding: 1.15rem 1.2rem;
  border: 1px solid var(--main-border-color);
  border-radius: 0.85rem;
  background: var(--card-bg);
  box-shadow: var(--card-shadow);
}

.ai-pick__task {
  margin-bottom: 1.1rem;
  color: var(--text-muted-color);
  font-size: 0.78rem;
  font-weight: 700;
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

.ai-pick strong {
  color: var(--heading-color);
  font-size: 1.45rem;
  line-height: 1.2;
}

.ai-pick__note {
  margin-top: auto;
  padding-top: 1rem;
  color: var(--text-muted-color);
  font-size: 0.9rem;
  line-height: 1.45;
}

@media (max-width: 576px) {
  .ai-picks {
    grid-template-columns: 1fr;
  }

  .ai-pick {
    min-height: 9rem;
  }
}
</style>
