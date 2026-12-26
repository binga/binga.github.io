---
layout: post
title: "AI era work thesis"
date: 2026-12-23 01:00:00 +0530
published: true
author: ps
slug: ai-era-work-thesis
description: "How software business models and work change once execution is cheap."
categories: [Applied AI]
tags: [work, agents, post-training, evals, ai-data]
---

## 1. Business models in software

In 2026, there are four ways to make money in software: sell tokens, sell data, sell ads, or sell outcomes. I'm only talking about software and the digital economy here, not hardware.

![Four equal hand-drawn blocks labeled Tokens, Data, Ads and Outcomes: the four broad ways to make money in software.](/assets/img/posts/ai-era-work-thesis/business-models-plain.png){: width="1440" height="586" }

- **Selling tokens** means serving model output at high throughput, for every kind of task and user.
- **Selling data** means building environments and datasets that encode the real world, so models can act in it and improve. Modern AI was built on compute, algorithms and data, and in 2026 data has one of the biggest headrooms of the three. That's why RL environment and data companies are multiplying. Tokens and data are separate businesses, but that's a separate post.
- **Selling ads** is monetizing attention, the most valuable resource beyond time, money and energy. It's the business Google, Meta and others are built on, and it will continue to exist in the AI era.
- **Selling outcomes** is a much smaller fourth category. It's the consulting business of the past decade turned into software: you help companies succeed in their workflows, and you're paid for the outcomes you deliver, not the hours you put in. Helping physical industries succeed is a good short-term option. In the long term, most businesses will benefit from data or tokens anyway, and the revenue here will be much lower than from selling either.

What about SaaS? It moves into token space. Most apps become harnesses on top of models, plus custom proprietary datasets.

## 2. Two roles: builder and seller

PMs, data scientists, engineers, GTM, sales and marketing are collapsing into two roles: builder and seller. PMs and data scientists are able to code and get prototypes in. Engineers can write specs. The barrier to crossing functions has dropped, and people who move across roles quickly get far more done at machine speed.

![PMs, data scientists, engineers, GTM, sales and marketing above a bracket that splits into two arrows, one to Builder and one to Seller.](/assets/img/posts/ai-era-work-thesis/two-roles-plain.png){: width="1440" height="880" }

## 3. Builder, seller, or both?

This is the biggest question many people in software face today. Building and selling need different core skills, so most people have to choose a side.

**Builders** go deep into an area on their own. They figure out the systems, identify the workflows, build evals and improve capabilities for customers, while handling infrastructure, security and scalability. They also need a good sense of what customers want and where model capabilities are, and they need to know how to bridge the gap.

**Sellers** are in front of customers. They empathize with them, understand their needs and meet them where they are. They have the interpersonal skills to negotiate and build the strong relationships that successful implementations and contracts depend on. They should also be able to prototype, even vibe-code. Custom software now takes hours or days instead of months or years, so this is the era of software for one. If you can show a vision on the spot, at the customer's site or in the middle of a conversation, you build trust.

If you are good at **both**, you are unstoppable. Naval Ravikant said it in [2018](https://x.com/naval/status/1002104154737684480): "Learn to sell. Learn to build. If you can do both, you will be unstoppable." That principle still holds.

![Hand-drawn Venn diagram with Builder on the left and Seller on the right; the overlap is marked Both, FDE.](/assets/img/posts/ai-era-work-thesis/builder-seller-both-plain.png){: width="1440" height="944" }

The forward deployed engineer (FDE) is the clearest mix of both. FDEs are deeply technical and understand customer problems well. They should think from first principles, work backwards, find the bottlenecks and the areas where AI value will be highest, and implement there. They are also a feedback loop to the product side, the people producing the tokens, so models get very good at those capabilities.

FDE roles are going through the roof. [Lenny's chart](https://x.com/lennysan/status/2120244660123902315) from November 2026 shows 1,450 open FDE jobs, 4.6x in a year. The data is from TrueUp and covers open roles at tech companies.

![FDE openings are exploding: 1,450 open FDE jobs, 4.6x in a year](/assets/img/posts/ai-era-work-thesis/fde-openings.jpg){: width="1456" height="1265" }

## 4. Knowing what you want, and knowing when you have it

Execution is cheap now. The scarce parts are writing a good specification and verifying the output. For anything done on a computer, that means a spec (or prompt) for the task plus the right verifier. If you get both right, execution follows and you have something to show.

![Spec plus verifier, marked as the scarce parts, leading down to execution and then to something to show.](/assets/img/posts/ai-era-work-thesis/spec-and-verifier-plain.png){: width="1440" height="896" }

## 5. Judgment and taste are the bottleneck

Because specifying and verifying matter so much, judgment and taste become the critical skills. People will increasingly be measured on their judgment in getting work done, not on raw execution, code, slides etc.

![Balance scale with judgment and taste on the lowered side, outweighing raw execution, code and slides on the raised side.](/assets/img/posts/ai-era-work-thesis/judgment-and-taste-plain.png){: width="1440" height="752" }

## 6. AI is a multiplier

AI raises the floor of every discipline for anyone, and that makes domain experts more valuable, not less. Deep specialists get the most out of AI. They know which problems need solving, they know where the frontier is, and they know how to verify the solutions. People who know things can get a lot more done with it.

![Illustrative sketch: AI raises the floor for everyone, and domain experts rise highest above the new floor.](/assets/img/posts/ai-era-work-thesis/ai-multiplier-plain.png){: width="1440" height="968" }

## 7. Labs will cover most of the economy, and data is the new bottleneck

Frontier labs' models will do extremely well in most economically valuable domains. To see which ones are left, take labor statistics on how much value each domain produces and compare them with the domains today's AI benchmarks cover. The gaps are the white spaces, and the trend says they will get filled.

Two good places to look: Karpathy's vibe-coded [US Job Market Visualizer](https://karpathy.ai/jobs/) ([code](https://github.com/karpathy/jobs)), a treemap of 342 occupations from the US Bureau of Labor Statistics, and [Mercor's](https://x.com/mercor/status/2110557079027265653) [Benchmark Map of the US economy](https://www.mercor.com/research/labor-index/benchmark-map/). Mercor finds that AI benchmarks cover only 208 of 923 occupations, and that 90% of hours worked in the US are not well covered.

![Mercor's Benchmark Map: 923 occupations in 22 job families, shaded by AI benchmark coverage. 208 of 923 have a task with at least 5 benchmark prompts.](/assets/img/posts/ai-era-work-thesis/mercor-benchmark-map.png){: width="1089" height="787" }
_Source: [Mercor's Benchmark Map](https://www.mercor.com/research/labor-index/benchmark-map/)_

AI data companies speed this up. They build the training datasets, and because labs value these datasets highly, there is a lot of money in this market.

Models have always needed data. Pre-training used the whole internet as input, and it was free to the labs. That was a one-time subsidy. Now post-training and RL take up 50% of frontier lab compute in 2Q26, 53% in 3Q26, and an estimated 55% in 4Q26 ([Social Capital's chart](https://x.com/socialcapital/status/2107239666781208693), using the SemiAnalysis Tokenomics Model). With RL, models need environments where they can take actions against applications, worlds and domains, get a reward, and improve.

So the bottleneck has moved to access: to real-world datasets, environments, products and domains. Companies are now building datasets and worlds. [whosellsdata.com](https://whosellsdata.com) lists 222 AI training data and RL environment vendors as of 25 Nov 2026. Labs will consume what they build fast, to protect their valuations and keep ARR growing.

## 8. Not "full automation": the work changes

Once models are very good in a domain, people working in that domain get a lot of value from them, and many more workflows become available through AI tokens. The value of human labor as it is done today, including cognitive labor, will fall in those domains. Salaries will be affected too.

Some people call this full automation. I dislike the term. Someone still has to know what they want, and know when they have it.

So the nature of human work changes. Models handle the low-level tasks, and judgment becomes the critical bottleneck in every domain.

![A loop between a person and models. The person says what they want, models do the low-level tasks, and the person decides whether it is right. That judgment is the bottleneck.](/assets/img/posts/ai-era-work-thesis/work-changes-plain.png){: width="1440" height="952" }
