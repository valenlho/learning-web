# Prompt 02: Build The Saga Site

Use this after you have a site brief and your assets are in `content/static/assets/`.

```text
If required details are missing or ambiguous, ask me concise questions before making changes.

I want you to build an app landing page in this Swift Saga static site template.

Before editing:
1. Inspect `README.md`, `Package.swift`, `Sources/`, `content/`, and `content/static/`.
2. Confirm where the homepage content, Swift templates, CSS, and static assets live.
3. If my app brief, asset paths, CTA URL, or privacy/support/contact information are missing, ask me questions before making changes.

Use this site brief:

- App name: JagaKin
- Target audience: Everyone. This caregiving app will involve a lot of people, especially the caregiver's family and friends. It supports caregivers of all ages.
- Problem the app solves: Free up the caregiver's time and reduce cognitive mental load by listing out all required tasks and delegating them.
- Top 3 benefits:
  1. Reduced mental load and cognitive fatigue (write down tasks once and delegate).
  2. Clarity of the day's tasks, schedules, and what needs to be done.
  3. Everyone is informed, aligned, and up-to-date on what needs to be done and what has happened.
- Primary call to action:
  - Label: Download on TestFlight
  - URL: https://testflight.apple.com/join/JyGZJ7nX
- Secondary call to action:
  - Label: View Companion PDF
  - URL: /static/assets/jagakin-poster.pdf
- Asset folder path in this repo:
  - content/static/assets/
- App icon filename: jagakin-icon.png (reorganized from "JagaKin Icon.png")
- Screenshot filenames: screen-1.png (reorganized from "Screen 1.png") and screen-2.png (reorganized from "Screen 2.png")
- App Store or TestFlight link: https://testflight.apple.com/join/JyGZJ7nX
- Privacy policy notes: Simple, friendly policy stating that JagaKin does not collect, store, or share personal data. All data is kept securely on the device and within private shared circles.
- Support/contact link or email: valentica.ongke@gmail.com
- Short FAQ:
  - Question: Is this app for you?
  - Answer: If you are a caregiver—caring for an aging parent, special needs child, or anyone else—then yes. JagaKin is built to support you.
  - Question: Can my less tech-savvy family members use it?
  - Answer: Yes. We designed JagaKin to be simple, focusing on clear text and intuitive buttons so anyone can help.
  - Question: Is there a cost to use JagaKin?
  - Answer: JagaKin is currently in public beta testing on TestFlight and is free to use.
- Desired visual direction:
  - Clean and professional, but welcoming. Emphasize on guiding. The app personality is like the big sister who is there for you or the senior nurse who will not judge or reprimand you, but is in this together with you to solve problems and take care of your loved ones.
- App Color Palette:
  - Main color: #2051B9 (Deep Trust Blue)
  - Contrast color: #FFB997 (Warm Peach/Coral)


Implementation requirements:
- Build a polished single-page app website.
- Keep editable marketing copy in Markdown where practical.
- Use Swift templates only for structure, reusable layout, metadata, and components that are awkward in Markdown.
- Use assets from `content/static/assets/`.
- Reference assets with public paths like `/static/assets/screenshot-home.png`.
- Include these sections when enough information is available:
  - Hero with app name, headline, subheadline, primary CTA, and app visual.
  - Benefits or features.
  - Screenshots or product preview.
  - App Store or TestFlight CTA.
  - FAQ.
  - Privacy/support/contact links.
- Include SEO title, meta description, and social sharing metadata if the template supports it. If it does not support these yet, ask before adding that capability.
- Make the page responsive for mobile and desktop.
- Avoid placeholder text unless you clearly mark it as TODO.
- Do not edit generated files in `deploy/` directly.

Style requirements:
- Use a visual direction that fits the app and audience.
- Avoid generic AI-looking purple gradient landing pages unless my brief explicitly asks for that.
- Keep text readable and buttons easy to tap on mobile.
- Do not use assets outside the repository unless I approve them.

Be sure to use skills as necessary for the following
- Frontend Design Skill
- Copywriting Skill
- Saga site building skill

After editing:
- Tell me which files changed.
- Tell me what command to run to preview the site.
- Tell me what to check in the browser.
```
