# {{ site.title }}

> {{ site.description }}

- Website: {{ '/' | absolute_url }}
- Resume (HTML): {{ '/resume/' | absolute_url }}
- Resume (PDF): {{ site.data.resume.pdf_url | absolute_url }}
- Writing: {{ '/posts/' | absolute_url }}
- Recommendations: {{ '/recommendations/' | absolute_url }}
- Atom Feed: {{ '/feed.xml' | absolute_url }}
- Full Context for LLMs: {{ '/llms-full.txt' | absolute_url }}

## Summary

{{ site.data.resume.summary }}

## Profiles

{% for link in site.social.links -%}
- {{ link }}
{% endfor %}
## Experience

{% for item in site.data.resume.experience -%}
- **{{ item.role }}**{% if item.company != '' %}, {{ item.company }}{% endif %} ({{ item.period }})
{% endfor %}
## Independent Research & Open Source

{% for proj in site.data.resume.projects -%}
- **{{ proj.title }}** ({{ proj.year }}): {{ proj.description }}{% if proj.links.size > 0 %} ({% for l in proj.links %}[{{ l.label }}]({{ l.url }}){% unless forloop.last %}, {% endunless %}{% endfor %}){% endif %}
{% endfor %}
## Technical Focus

{% for tf in site.data.resume.technical_focus -%}
- **{{ tf.category }}**: {{ tf.items }}
{% endfor %}
## Writing

{% for post in site.posts -%}
- [{{ post.title }}]({{ post.url | absolute_url }}) ({{ post.date | date: '%Y-%m-%d' }}){% if post.description %}: {{ post.description }}{% endif %}
{% endfor %}
