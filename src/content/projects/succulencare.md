---
title: "SucculenCare"
description: "A succulent care site with 60+ guides, an index of 357 plants and free calculators for water, soil and pet safety. Static pages on Cloudflare, with the data checked at build time."
summary: "A site about keeping succulents alive: 60+ guides, 357 plants from A to Z, and free tools for watering, soil and pet safety. It began as a mobile app; the site is what stayed."
pubDatetime: 2025-11-21T09:00:00-03:00
modDatetime: 2026-12-26T12:00:00-03:00
status: "Live"
url: "https://www.succulencare.com"
tech:
  - Next.js
  - TypeScript
  - Tailwind CSS
  - Cloudflare Workers
  - Blender/Python
tags:
  - typescript
  - cloudflare
  - web
  - ai-agents
  - architecture
  - build-log
ogImage: "@/assets/images/og/succulencare.jpg"
cover:
  kind: image
  src: "@/assets/images/covers/succulencare.jpg"
  alt: "The SucculenCare home page: the question 'What is your succulent trying to tell you?' over buttons for symptoms such as mushy yellow leaves, beside a photo of potted succulents on wooden shelves"
---

**[SucculenCare](https://www.succulencare.com) helps people keep succulents
alive.** It has 60+ guides, an index of 357 plants and a few free calculators. It
is in English and free to use. Many of the guides carry Amazon affiliate links,
marked as paid.

I designed the rules, the data checks and the structure, and built it with Claude
Code.

Someone with a sick plant often does not know its name. So the home page starts
from what they can see: pick "mushy, yellow leaves" or "white cottony tufts",
and it gives the likely cause and the first thing to do.

## What is on it

- **[Plants from A to Z](https://www.succulencare.com/plants):** 357 succulents
  and cacti, with light, water, cold and pet safety for each. Search works on
  common and scientific names.
- **[Problem guides](https://www.succulencare.com/blog/troubleshooting):**
  sorted by what you see on the plant, such as
  [a black stem](https://www.succulencare.com/blog/how-to-save-rotting-succulent-black-stem)
  or [white powder](https://www.succulencare.com/blog/white-powder-on-succulents-farina-vs-mildew).
- **[Care guides](https://www.succulencare.com/blog/care-tips):** watering,
  light, [repotting](https://www.succulencare.com/blog/how-to-repot-succulents-guide)
  and [growing new plants from leaves](https://www.succulencare.com/blog/how-to-propagate-succulents-from-leaves).
- **[What to buy](https://www.succulencare.com/blog/product-reviews):** soil,
  pots and grow lights, compared on what makers publish.
- **[Tools](https://www.succulencare.com/tools):** calculators for
  [watering](https://www.succulencare.com/tools/succulent-watering-calculator)
  and for [soil and pots](https://www.succulencare.com/tools/soil-and-pot-calculator),
  and a [pet safety checker](https://www.succulencare.com/tools/pet-safe-succulents).

![Part of the plant index under the letter C: ten plant cards with a picture, common and scientific name, and lines for light, water, frost and pets. Most cards credit a photographer and a Creative Commons licence; California Sunset says "Illustration by SucculenCare, not a photo"](@/assets/images/succulencare-plant-index.png)

## It started as an app

The project started in September 2025 as a mobile app for looking after plants,
built with React Native. In November the website became the app's marketing page,
and the first guides went up there. In March 2026 I dropped the app and kept the
site.

In December 2026 I rebuilt the whole thing: new design, new structure, and a
move from Vercel to Cloudflare. By then no page needed a server, so the
middleware and the API routes went too. Every page is now an HTML file made at
build time. The only code that runs on a request is a small Worker that writes
the RSS feeds Pinterest reads.

In the 12 months before the rebuild, the site appeared 405,000 times in Google
Search and got 1,682 clicks. Turning more of those views into visits is the main
goal now.

## The calculator gives a range, not an order

"Water every ten days" is wrong for most pots. The
[watering calculator](https://www.succulencare.com/tools/succulent-watering-calculator)
asks for the plant, season, place, pot width and material, and answers with a
range of days after which to **check the soil**. It can add the reminder to a
calendar.

![The watering calculator set to a snake plant, in winter, at a sunny window, in a 6-inch glazed or plastic pot. The answer reads "Check the soil every 4 to 6 weeks", with the next check on January 26 and buttons for Google Calendar, Apple and Outlook](@/assets/images/succulencare-watering-calculator.png)

The starting point comes from university extension services. The adjustments for
pot size, clay or a dark room are a rule of thumb, and the page says so. The
soil calculator shares its formulas with the
[soil](https://www.succulencare.com/blog/best-soil-for-succulents-in-pots) and
[pot](https://www.succulencare.com/blog/choosing-the-right-succulent-pot)
guides, so the tool and the articles cannot give different numbers.

## Saying a plant is not listed

The [pet checker](https://www.succulencare.com/tools/pet-safe-succulents) follows
the ASPCA's plant lists. Of the 357 plants, 83 count as toxic, 71 as non-toxic
and **203 are not covered**. It would be easy to show those 203 as safe. The
site says they are not listed, and to keep them out of reach.

![The pet safety checker with "crassula" typed in: jade plant is marked toxic to cats and dogs, with signs and a link to the ASPCA entry, while bearded crassula is marked "Not listed. Keep it out of reach"](@/assets/images/succulencare-pet-checker.png)

The plant index shows the same information, and a mistake here could hurt an
animal. So the build compares the index with the reasons behind each answer, and
stops if they ever disagree. Several guides, including the ones on
[cats](https://www.succulencare.com/blog/are-succulents-poisonous-to-cats-toxic-safe-guide)
and [dogs](https://www.succulencare.com/blog/are-succulents-poisonous-to-dogs-toxic-safe-guide),
read from that same file.

```ts file="packages/web/src/lib/content/pets.ts"
export const PET_ANSWERS: PetAnswer[] = PLANT_INDEX.map((plant) => {
  const answer = reason(plant)
  // The index, the plant pages and this tool must never disagree.
  if (answer.status !== plant.pets) { // [!code highlight]
    throw new Error(`${plant.latin}: plant-index.json says ${plant.pets}, pets.ts says ${answer.status}`)
  }
```

## When there is no photo

A picture has to show the plant it names. 338 of the 357 are photos under open
licences, mostly from iNaturalist, and each photographer is credited on the
card. The site also keeps a
[credits page](https://www.succulencare.com/photo-credits).

For the other 19, mostly cultivars, there was no photo the site could use. Those are
3D scenes written in Python and rendered in Blender, leaf by leaf, with no image
generator involved. The first attempts looked like wax. Hard sunlight, scarred
leaves and specks of soil fixed that. Each one is labelled as an illustration.

![Three rendered succulents in terracotta pots on a wooden bench: a pale grey-green Echeveria 'Lola' rosette, an orange-pink Graptosedum 'California Sunset', and the stacked green columns of Peperomia columella](@/assets/images/succulencare-illustrations.webp)

## Written with Claude, under written rules

Since late December Claude also researches and drafts guides on a daily routine. I read and approve each one
before it is published. The process has written rules:

- At most two pages a day, counting rewrites.
- Every fact needs a source that says it, and a page that fails a review is not
  published that day.
- No claim that we tested or own a product.
- After publishing, a script checks that the live pages load and that every shop
  link carries the site's affiliate tag.

The routine is new, and I do not know yet how well it holds up over months.

## What is still missing

- **Old guides.** Most of the older guides are still waiting to be checked against
  sources and rewritten.
- **Depth in the index.** Most of the 357 plants have the basics and no full
  guide of their own.
- **Hands-on testing.** Products are compared on published specifications, not
  tested by hand.
