# Image sources — Techfest IIT Bombay 2026 site

This file tracks where every photograph on the site comes from, so nothing
gets deployed without a clear, checkable source. **Verify licensing/usage
permission again before public launch** — this list reflects what was
verifiable from the outside on 2026‑08‑29, not a rights clearance.

How to populate `/assets/images/`: run `scripts/fetch-real-images.sh` on a
machine with normal internet access. It downloads everything marked
✅ below. Everything marked ⏳ needs to come from Techfest's own media team —
see "Still needed" at the bottom.

---

## ✅ Verified — real, officially-published photographs

All seven of these come from IIT Bombay's own Alumni & Corporate Relations
office recap of Techfest 2025, credited in the article to Techfest/IIT
Bombay's Facebook and LinkedIn accounts.

| Local file | Used on | Source URL | Credit |
|---|---|---|---|
| `techfest-keynote-stage.jpg` | About / Lectures / Stats bg | `https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0000s_0000_Layer-21_0002_TF.jpg` | Techfest / IIT Bombay, via `acr.iitbombay.org/techfest-2025/` |
| `techfest-audience-keynote.jpg` | Human Moment / Lectures | same as above | Techfest / IIT Bombay |
| `techfest-speakers-stage.jpg` | Lectures | `https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0002_Layer-22-1024x432.jpg` | Techfest / IIT Bombay — shows N. R. Narayana Murthy and Gen. Anil Chauhan on stage |
| `techfest-space-symposium-crowd.jpg` | Human Moment | `https://acr.iitbombay.org/wp-content/uploads/2026/02/1364x576_0001_Layer-30-1024x432.jpg` | Techfest / IIT Bombay — India's first Space Symposium, with ISRO/Gaganyaan astronauts |
| `techfest-humanoid-dance.jpg` | Human Moment / Exhibitions / Universe | `https://acr.iitbombay.org/wp-content/uploads/2026/02/Tech-Fest-Day_humanoid-dance-1024x432.jpg` | Techfest / IIT Bombay — humanoid robot performance |
| `techfest-techconnect-exhibition-01.jpg` | Scale / Exhibitions / TechConnect | `https://acr.iitbombay.org/wp-content/uploads/2026/02/Collage_1364x576_TechFest_para-1024x432.jpg` | Techfest / IIT Bombay — TechConnect 2025 exhibition floor |
| `techfest-techconnect-exhibition-02.jpg` | Exhibitions / Events / TechConnect | `https://acr.iitbombay.org/wp-content/uploads/2026/02/Collage_1364x576_TechFest_para-2-1024x432.jpg` | Techfest / IIT Bombay — TechConnect 2025 exhibition floor |

**Source article:** https://acr.iitbombay.org/techfest-2025/ — "Image and story
sources: IITB Facebook / LinkedIn" (linked individually in the article footer).
These are IIT Bombay's own alumni-relations office republishing IIT
Bombay/Techfest's own social media photography, so provenance is clean, but
confirm reuse permission with Techfest's media team before shipping — the
article doesn't itself carry a reuse license.

## ⚠️ Logo — needs manual pull (not a guessable URL)

`techfest-logo.jpg` — Wikimedia Commons hosts a CC BY‑SA 3.0 Techfest logo at
https://commons.wikimedia.org/wiki/File:Logo_of_Techfest,IIT_Bombay.jpg.
Wikimedia's actual image URLs are content-hashed
(`upload.wikimedia.org/wikipedia/commons/<hash>/<file>`) and that hash isn't
predictable from the file page URL, so don't guess it — open the file page
and use Commons' own "Original file" download link. **Attribution required:**
credit the uploader per the file page, link to CC BY‑SA 3.0
(https://creativecommons.org/licenses/by-sa/3.0), and note if the image is
resized/treated (grayscale + grain, as this site does to every photo, counts
as a derivative — the license permits it, but it must still be credited).

## ⏳ Still needed — no verifiable public source found

For the following, no genuine Techfest/IIT Bombay photograph could be found
and verified through publicly crawlable pages. Rather than substitute stock
photography or generated artwork (both explicitly ruled out for this site),
these slots are wired up to show the site's dark monochrome/grid fallback
pattern until real files are dropped in — never a broken-image icon, and
never something misrepresented as real when it isn't.

| Local file | Used on | What's needed |
|---|---|---|
| `techfest-robowars-arena.jpg` | Competitions / Universe / Ecosystem | Robowars arena combat — teams, sparks, robots. Techfest's own Robowars Instagram (`@robowars.techfest`) or press kit would have this. |
| `techfest-drones.jpg` | Competitions | Drone competition / drone show photography. |
| `techfest-robotics-competition.jpg` | Competitions / Universe | General robotics-competition floor shot, distinct from Robowars. |
| `techfest-coding-ai.jpg` | Competitions | Coding / AI-ML competition photography. |
| `techfest-workshop-session.jpg` | Scale / Events / Workshops (full-bleed) | Interior workshop shot — students at laptops/hardware, instructor teaching. |
| `techfest-technoholix-night.jpg` | Events / Technoholix / Universe | Night-time Technoholix stage — lights, crowd, performers. |
| `techfest-campus.jpg` | Scale / Universe | Campus/signage/crowd shot establishing IIT Bombay + Techfest branding. |
| `techfest-archive-1998.jpg` | Timeline (1998) | Genuine archival photo — label stays "ARCHIVE" regardless; do not caption as confirmed-1998 unless Techfest's own archive confirms the year. |
| `techfest-archive-2003.jpg` | Timeline (2003) | Same as above, 2003. |
| `techfest-archive-2009.jpg` | Timeline (2009) | Same as above, 2009. |
| `techfest-archive-2016.jpg` | Timeline (2016) | Same as above, 2016. |
| `techfest-2026-teaser.jpg` | Timeline (2026) | Techfest 2026 hasn't happened yet as of this build — intentionally left unfilled rather than backdating a 2025 photo. |

The best source for all of the above is Techfest's own official media/press
kit or the organising team's internal photo drive — none of it is reliably
locatable through public web search or crawlable news coverage.

## Never claim ownership

None of these photographs are this project's own work. Every one belongs to
Techfest, IIT Bombay, or (for the logo) its Wikimedia Commons contributor.
This site treats them (crop, grayscale, grain, borders) but does not claim
authorship, and public deployment should carry a visible photo-credit line
consistent with the table above.
