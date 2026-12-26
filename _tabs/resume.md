---
layout: page
title: Resume
description: "Resume of Phani Srikanth — Principal Scientist and Director of Applied AI at NetApp, formerly Microsoft Security Research, Reliance Jio, Atrium, and Housing.com."
icon: fas fa-file-alt
order: 4
seo:
  type: WebPage
---

{% assign r = site.data.resume %}

<div class="resume-doc">
  <div class="resume-actions">
    <a
      class="resume-btn resume-btn--primary"
      href="{{ r.pdf_url | relative_url }}"
      target="_blank"
      rel="noopener noreferrer"
    >
      <i class="fas fa-file-pdf fa-fw me-1" aria-hidden="true"></i>
      Open Resume PDF
    </a>
    <a
      class="resume-btn"
      href="{{ r.pdf_url | relative_url }}"
      download="Phani_Srikanth_Resume.pdf"
    >
      <i class="fas fa-download fa-fw me-1" aria-hidden="true"></i>
      Download PDF
    </a>
  </div>

  <header class="resume-header" id="contact">
    <p class="resume-contact">
      <span>{{ r.location }}</span>
      <span aria-hidden="true"> &middot; </span>
      {% assign email_parts = r.email | split: '@' %}
      <a href="javascript:void(location.href='mailto:'+['{{ email_parts[0] }}','{{ email_parts[1] }}'].join('@'))">
        {{- email_parts[0] }}<span aria-hidden="true">@</span>{{ email_parts[1] -}}
      </a>
      <span aria-hidden="true"> &middot; </span>
      <a href="{{ r.website.url }}">{{ r.website.label }}</a>
      <span aria-hidden="true"> &middot; </span>
      <a href="{{ r.linkedin.url }}" target="_blank" rel="noopener noreferrer">{{ r.linkedin.label }}</a>
      <span aria-hidden="true"> &middot; </span>
      <a href="{{ r.github.url }}" target="_blank" rel="noopener noreferrer">{{ r.github.label }}</a>
    </p>
  </header>

  <section class="resume-section" aria-labelledby="resume-summary">
    <h2 id="resume-summary">Summary</h2>
    <p>{{ r.summary }}</p>
  </section>

  <section class="resume-section" aria-labelledby="resume-experience">
    <h2 id="resume-experience">Experience</h2>
    {% for item in r.experience %}
      <article class="resume-entry">
        <div class="resume-entry__head">
          <h3>{{ item.role }}</h3>
          <span class="resume-entry__period">{{ item.period }}</span>
        </div>
        {% if item.company != '' or item.location != '' %}
          <p class="resume-entry__sub">
            {% if item.company != '' %}<strong>{{ item.company }}</strong>{% endif %}
            {% if item.company != '' and item.location != '' %}<span aria-hidden="true"> &middot; </span>{% endif %}
            {% if item.location != '' %}<span>{{ item.location }}</span>{% endif %}
          </p>
        {% endif %}
        <ul class="resume-list">
          {% for bullet in item.bullets %}
            {% if bullet.label %}
              <li><strong>{{ bullet.label }}</strong> {{ bullet.text }}</li>
            {% else %}
              <li>{{ bullet }}</li>
            {% endif %}
          {% endfor %}
        </ul>
      </article>
    {% endfor %}
  </section>

  <section class="resume-section" aria-labelledby="resume-projects">
    <h2 id="resume-projects">Independent Research &amp; Open Source with Agentic Coding</h2>
    {% for proj in r.projects %}
      <article class="resume-entry resume-entry--compact">
        <div class="resume-entry__head">
          <h3>
            {{ proj.title }}
            {% if proj.links.size > 0 %}
              <span class="resume-inline-links">
                ({%- for l in proj.links -%}
                  <a href="{{ l.url }}" target="_blank" rel="noopener noreferrer">{{ l.label }}</a>
                  {%- unless forloop.last %}, {% endunless -%}
                {%- endfor -%})
              </span>
            {% endif %}
          </h3>
          <span class="resume-entry__period">{{ proj.year }}</span>
        </div>
        <p>{{ proj.description }}</p>
      </article>
    {% endfor %}
  </section>

  <section class="resume-section" aria-labelledby="resume-technical-focus">
    <h2 id="resume-technical-focus">Technical Focus</h2>
    <dl class="resume-skills">
      {% for tf in r.technical_focus %}
        <div class="resume-skills__row">
          <dt>{{ tf.category }}</dt>
          <dd>{{ tf.items }}</dd>
        </div>
      {% endfor %}
    </dl>
  </section>

  <section class="resume-section" aria-labelledby="resume-education">
    <h2 id="resume-education">Education</h2>
    <ul class="resume-meta-list">
      {% for edu in r.education %}
        <li>
          <span>{{ edu.degree }}</span>
          <span class="resume-entry__period">{{ edu.year }}</span>
        </li>
      {% endfor %}
    </ul>
  </section>

  <section class="resume-section" aria-labelledby="resume-publications">
    <h2 id="resume-publications">Publications and Patents</h2>
    <ul class="resume-meta-list">
      {% for pub in r.publications_and_patents %}
        <li>
          <span>
            <strong>{{ pub.title }}</strong>
            {% if pub.detail != '' %} {{ pub.detail }}{% endif %}
          </span>
          <span class="resume-entry__period">{{ pub.venue }}</span>
        </li>
      {% endfor %}
    </ul>
  </section>
</div>
