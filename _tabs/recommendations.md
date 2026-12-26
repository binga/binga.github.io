---
layout: page
title: Recommendations
description: "A curated reading list of articles and essays on research, career, strategy, writing, and thinking recommended by Phani Srikanth."
icon: fas fa-bookmark
order: 5
seo:
  type: CollectionPage
---

{% assign recs = site.data.recommendations %}
{% assign all_tags = '' | split: '' %}
{% for r in recs %}
  {% for t in r.tags %}
    {% unless all_tags contains t %}
      {% assign all_tags = all_tags | push: t %}
    {% endunless %}
  {% endfor %}
{% endfor %}
{% assign sorted_tags = all_tags | sort_natural %}
{% assign grouped_years = recs | group_by: 'year' | sort: 'name' | reverse %}

<p>A curated list of articles and essays I find worth reading.</p>

<div class="rec-filters" id="recFilters" role="group" aria-label="Filter recommendations by topic">
  <button type="button" class="tag-btn active" data-tag="all" aria-pressed="true">All</button>
  {% for tag in sorted_tags %}
    <button type="button" class="tag-btn" data-tag="{{ tag | escape }}" aria-pressed="false">{{ tag | escape }}</button>
  {% endfor %}
</div>

<p class="rec-count" id="recCount" role="status" aria-live="polite">
  Showing {{ recs.size }} of {{ recs.size }} articles
</p>

<div class="rec-timeline" id="recList">
  {% for group in grouped_years %}
    <section class="rec-year-group" data-year="{{ group.name }}" aria-labelledby="rec-year-{{ group.name }}">
      <h2 class="rec-year lead" id="rec-year-{{ group.name }}">
        <time datetime="{{ group.name }}">{{ group.name }}</time>
      </h2>
      <ul class="rec-year-list">
        {% for r in group.items %}
          <li class="rec-entry" data-tags="|{{ r.tags | join: '|' | escape }}|">
            <a
              class="rec-title"
              href="{{ r.url | escape }}"
              target="_blank"
              rel="noopener noreferrer"
            >
              {{- r.title | escape -}}
            </a>
          </li>
        {% endfor %}
      </ul>
    </section>
  {% endfor %}
</div>

<script defer src="{{ '/assets/js/recommendations.js' | relative_url }}"></script>
