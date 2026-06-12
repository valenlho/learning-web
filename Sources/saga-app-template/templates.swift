import Foundation
import HTML
import Saga
import SagaPathKit
import SagaSwimRenderer

// Dynamic relative path helpers to support hosting on subpaths (like GitHub Pages) and local dev
func relativeRootPrefix(for url: String) -> String {
  let cleaned = url.hasPrefix("/") ? String(url.dropFirst()) : url
  let components = cleaned.split(separator: "/").filter { !$0.isEmpty }
  if components.isEmpty {
    return "./"
  }
  return String(repeating: "../", count: components.count)
}

func relativeUrl(for path: String, prefix: String) -> String {
  if path.hasPrefix("http://") || path.hasPrefix("https://") || path.hasPrefix("mailto:") || path.hasPrefix("#") {
    return path
  }
  let cleanPath = path.hasPrefix("/") ? String(path.dropFirst()) : path
  return prefix + cleanPath
}

func baseHtml(title pageTitle: String, relativePrefix: String, @NodeBuilder children: () -> NodeConvertible) -> Node {
  html(lang: "en-US") {
    head {
      meta(charset: "utf-8")
      meta(content: "width=device-width, initial-scale=1", name: "viewport")
      title { pageTitle + " | JagaKin" }
      meta(content: "JagaKin helps families and friends coordinate care tasks, track daily routines, and delegate responsibilities—easing the mental load of caregiving.", name: "description")
      meta(content: "JagaKin | Collaborative Caregiving Coordination", name: "og:title")
      meta(content: "JagaKin helps families and friends coordinate care tasks, track daily routines, and delegate responsibilities.", name: "og:description")
      meta(content: relativeUrl(for: "/static/assets/screen-1.png", prefix: relativePrefix), name: "og:image")
      meta(content: "website", name: "og:type")
      meta(content: "https://valenticaongke.github.io/learning-web", name: "og:url")
      meta(content: "summary_large_image", name: "twitter:card")
      meta(content: "JagaKin | Collaborative Caregiving Coordination", name: "twitter:title")
      meta(content: "JagaKin helps families and friends coordinate care tasks, track daily routines, and delegate responsibilities.", name: "twitter:description")
      meta(content: relativeUrl(for: "./static/assets/screen-1.png", prefix: relativePrefix), name: "twitter:image")
      link(href: relativeUrl(for: Saga.hashed("./static/style.css"), prefix: relativePrefix), rel: "stylesheet")
    }
    body {
      header(class: "site-header") {
        nav(class: "site-nav") {
          a(class: "site-title", href: relativeUrl(for: "/", prefix: relativePrefix)) {
            img(
              alt: "JagaKin Logo",
              class: "w-8 h-8 rounded-lg shadow-sm border border-line",
              src: relativeUrl(for: "./static/assets/jagakin-icon.png", prefix: relativePrefix)
            )
            span { SiteMetadata.name }
          }
          div(class: "nav-links") {
            a(href: relativeUrl(for: "/#features", prefix: relativePrefix)) { "Features" }
            a(href: relativeUrl(for: "/#screenshots", prefix: relativePrefix)) { "App Tour" }
            a(href: relativeUrl(for: "/#faq", prefix: relativePrefix)) { "FAQ" }
            a(
              class: "hidden sm:inline-flex items-center justify-center rounded-full bg-accent/10 px-4 py-2 text-xs font-bold text-accent hover:bg-accent/20 no-underline transition-all",
              href: "https://testflight.apple.com/join/JyGZJ7nX"
            ) { "Download Beta" }
          }
        }
      }
      main {
        children()
      }
      footer {
        div(class: "footer-content") {
          div(class: "flex flex-col md:flex-row items-center gap-4 text-center md:text-left") {
            a(
              class: "flex items-center gap-2 text-lg font-bold text-surface no-underline hover:text-secondary hover:no-underline transition-colors",
              href: relativeUrl(for: "/", prefix: relativePrefix)
            ) {
              img(
                alt: "JagaKin Icon",
                class: "w-6 h-6 rounded-md shadow-md",
                src: relativeUrl(for: "/static/assets/jagakin-icon.png", prefix: relativePrefix)
              )
              span { SiteMetadata.name }
            }
            span(class: "hidden md:inline text-surface/20") { "|" }
            p(class: "text-sm text-surface/60 m-0") {
              "Built for caregivers. In this together."
            }
          }
          div(class: "footer-nav") {
            a(href: relativeUrl(for: "/privacy-policy/", prefix: relativePrefix)) { "Privacy Policy" }
            span(class: "text-surface/20") { "|" }
            a(href: "mailto:valentica.ongke@gmail.com") { "Support & Contact" }
          }
        }
        div(class: "container-custom mt-8 pt-8 border-t border-surface/10 text-center text-xs text-surface/40") {
          p(class: "m-0") {
            "Built with "
            a(class: "text-surface/50 hover:text-surface underline", href: "https://github.com/loopwerk/Saga") { "Saga" }
            ". Landing page crafted for JagaKin public beta."
          }
        }
      }
    }
  }
}

func renderArticle(context: ItemRenderingContext<ArticleMetadata>) -> Node {
  let prefix = relativeRootPrefix(for: context.item.url)
  return baseHtml(title: context.item.title, relativePrefix: prefix) {
    div(class: "container-custom py-12 md:py-20") {
      article(class: "page max-w-3xl mx-auto") {
        h1 { context.item.title }
        ul(class: "tags") {
          context.item.metadata.tags.map { tag in
            li {
              a(href: relativeUrl(for: "/articles/tag/\(tag.slugified)/", prefix: prefix)) { tag }
            }
          }
        }
        Node.raw(context.item.body)
      }
    }
  }
}

func renderArticles(context: ItemsRenderingContext<ArticleMetadata>) -> Node {
  let prefix = "../" // list is always at articles/index.html
  return baseHtml(title: "Articles", relativePrefix: prefix) {
    div(class: "container-custom py-12 md:py-20") {
      div(class: "page max-w-3xl mx-auto") {
        h1 { "Articles" }
        context.items.map { article in
          div(class: "article-card") {
            h2 {
              a(href: relativeUrl(for: article.url, prefix: prefix)) { article.title }
            }
            if let summary = article.metadata.summary {
              p { summary }
            }
          }
        }
      }
    }
  }
}

func renderTag<T>(context: PartitionedRenderingContext<T, ArticleMetadata>) -> Node {
  let prefix = "../../../" // tags are always at articles/tag/[tag]/index.html
  return baseHtml(title: "Articles tagged \(context.key)", relativePrefix: prefix) {
    div(class: "container-custom py-12 md:py-20") {
      div(class: "page max-w-3xl mx-auto") {
        h1 { "Articles tagged \(context.key)" }
        context.items.map { article in
          div(class: "article-card") {
            h2 {
              a(href: relativeUrl(for: article.url, prefix: prefix)) { article.title }
            }
          }
        }
      }
    }
  }
}

func renderPage(context: ItemRenderingContext<EmptyMetadata>) -> Node {
  let prefix = relativeRootPrefix(for: context.item.url)
  if context.item.relativeSource.string == "index.md" {
    return renderHome(context: context, relativePrefix: prefix)
  }
  return baseHtml(title: context.item.title, relativePrefix: prefix) {
    div(class: "container-custom py-12 md:py-20") {
      div(class: "page max-w-3xl mx-auto") {
        h1 { context.item.title }
        Node.raw(context.item.body)
      }
    }
  }
}

func renderHome(context: ItemRenderingContext<EmptyMetadata>, relativePrefix: String) -> Node {
  baseHtml(title: "Caregiving is a shared journey", relativePrefix: relativePrefix) {
    // 1. Hero Section
    div(class: "hero-section") {
      div(class: "hero-grid") {
        div(class: "hero-content") {
          div(class: "hero-badge") {
            span { "Public Beta Now Open on TestFlight" }
          }
          h1(class: "hero-title") {
            "Caregiving is a shared journey."
            br()
            "Let's make it easier, together."
          }
          p(class: "hero-subtitle") {
            "JagaKin helps families and friends coordinate tasks, track daily routines, and delegate responsibilities—so you never have to carry the caregiving load alone."
          }
          div(class: "hero-actions") {
            a(class: "btn-primary", href: "https://testflight.apple.com/join/JyGZJ7nX", target: "_blank") {
              img(
                alt: "JagaKin Icon",
                class: "w-5 h-5 mr-2 -ml-1",
                src: relativeUrl(for: "/static/assets/jagakin-icon.png", prefix: relativePrefix)
              )
              span { "Download on TestFlight" }
            }
            a(
              class: "btn-secondary",
              href: relativeUrl(for: "/static/assets/jagakin-poster.pdf", prefix: relativePrefix),
              target: "_blank"
            ) {
              span { "View Companion PDF" }
            }
          }
        }
        div(class: "hero-visual") {
          div(class: "relative w-full max-w-[280px] md:max-w-[320px] aspect-[9/16]") {
            // Dashboard screenshot (main overlap)
            img(
              alt: "JagaKin Dashboard Screenshot",
              class: "w-56 md:w-64 rounded-[2.2rem] shadow-2xl border-4 border-ink/5 relative z-10 transition-transform duration-500 hover:scale-[1.02]",
              src: relativeUrl(for: "/static/assets/screen-1.png", prefix: relativePrefix)
            )
            // Task List screenshot (secondary overlap)
            img(
              alt: "JagaKin Care Coordination Screenshot",
              class: "w-48 md:w-56 rounded-[2rem] shadow-2xl border-4 border-ink/5 absolute -right-12 -bottom-6 opacity-95 transition-transform duration-500 hover:scale-[1.02] hover:z-20",
              src: relativeUrl(for: "/static/assets/screen-2.png", prefix: relativePrefix)
            )
          }
        }
      }
    }

    // 2. The Challenge (Problem Statement)
    div(class: "section-padding bg-surface/40 border-y border-line/50") {
      div(class: "container-custom text-center max-w-3xl") {
        span(class: "section-tag") { "The Caregiver's Reality" }
        h2(class: "section-title") { "The weight isn't just the work. It's the mental load." }
        p(class: "section-desc") {
          "The hardest part of caregiving isn't performing the individual tasks. It's keeping track of medication times, doctor visits, dietary needs, and schedules. It's the cognitive exhaustion of tracking it all alone, and the constant stress of updating others via endless, fragmented text messages."
        }
      }
    }

    // 3. Features & Benefits Grid
    div(class: "section-padding", id: "features") {
      div(class: "section-header") {
        span(class: "section-tag") { "How JagaKin Helps" }
        h2(class: "section-title") { "Built to lift the load" }
        p(class: "section-desc") {
          "JagaKin acts as a gentle, organized assistant, giving your family a shared space to simplify routines and tasks."
        }
      }
      div(class: "features-grid") {
        div(class: "feature-card") {
          div(class: "feature-icon-wrapper") { "🧠" }
          h3(class: "feature-title") { "Reduce Cognitive Fatigue" }
          p(class: "feature-text") {
            "Write tasks down once. JagaKin acts as the central source of truth for alerts and schedules, freeing up valuable mental space so you can focus on being present."
          }
        }
        div(class: "feature-card") {
          div(class: "feature-icon-wrapper") { "📅" }
          h3(class: "feature-title") { "Clarity of the Day's Tasks" }
          p(class: "feature-text") {
            "See a clean, chronological timeline of today's care requirements. Everyone in your caregiving circle can check in and see exactly what needs to be done next."
          }
        }
        div(class: "feature-card") {
          div(class: "feature-icon-wrapper") { "🤝" }
          h3(class: "feature-title") { "Delegate with Confidence" }
          p(class: "feature-text") {
            "Assign medication, grocery runs, or visits directly to family members or close friends with a simple tap. Keep everyone in the loop without the guilt or friction."
          }
        }
      }
    }

    // 4. "Big Sister" / Supportive Nurse Callout Banner
    div(class: "quote-section") {
      div(class: "quote-container") {
        p(class: "quote-text") {
          "\"Asking for help is not a sign of failure—it is how we care best for the ones we love, and how we protect ourselves along the way. You do not have to carry it all alone.\""
        }
        span(class: "quote-author") { "Your JagaKin Companions" }
      }
    }

    // 5. Screenshots Showcase & Bullet points
    div(class: "showcase-section", id: "screenshots") {
      div(class: "showcase-container") {
        div(class: "showcase-image-wrapper") {
          img(
            alt: "JagaKin Dashboard Screen",
            class: "showcase-screen -rotate-2 hover:rotate-0 transition-transform duration-500",
            src: relativeUrl(for: "/static/assets/screen-1.png", prefix: relativePrefix)
          )
          img(
            alt: "JagaKin Task Delegate Screen",
            class: "showcase-screen rotate-2 hover:rotate-0 transition-transform duration-500",
            src: relativeUrl(for: "/static/assets/screen-2.png", prefix: relativePrefix)
          )
        }
        div(class: "showcase-content") {
          span(class: "section-tag") { "Interface Tour" }
          h2(class: "text-3xl font-extrabold text-ink tracking-tight mb-4") {
            "Compassionate design."
            br()
            "Simple for all ages."
          }
          p(class: "text-muted leading-relaxed mb-6") {
            "We believe that tools built for caregivers must be simple, readable, and welcoming. JagaKin is designed to be accessible even for less tech-savvy family and friends."
          }
          ul(class: "bullet-list") {
            li(class: "bullet-item") {
              span(class: "bullet-icon") { "✓" }
              p(class: "text-sm text-muted mb-0 font-medium") {
                "Large, accessible typography and high-contrast buttons for elderly users or busy hands."
              }
            }
            li(class: "bullet-item") {
              span(class: "bullet-icon") { "✓" }
              p(class: "text-sm text-muted mb-0 font-medium") {
                "Clear task progress rings that keep the entire family updated in real-time."
              }
            }
            li(class: "bullet-item") {
              span(class: "bullet-icon") { "✓" }
              p(class: "text-sm text-muted mb-0 font-medium") {
                "One-click export option for medical lists and daily routines to show doctors or nurses."
              }
            }
          }
        }
      }
    }

    // 6. FAQ Section
    div(class: "section-padding bg-panel/30 border-t border-line/45", id: "faq") {
      div(class: "section-header") {
        span(class: "section-tag") { "Common Questions" }
        h2(class: "section-title") { "Have questions? We're here to help." }
      }
      div(class: "faq-list mx-auto max-w-3xl") {
        div(class: "faq-item") {
          h3(class: "faq-question") { "Is JagaKin right for me?" }
          p(class: "faq-answer") {
            "If you coordinate care for an aging parent, a child with special needs, or any relative or friend requiring assistance—whether managing medicine, cooking meals, or taking them to checkups—then yes. JagaKin is built precisely to ease your workload."
          }
        }
        div(class: "faq-item") {
          h3(class: "faq-question") { "Can my family members use it without feeling overwhelmed?" }
          p(class: "faq-answer") {
            "Yes. We avoided clunky forms, clinical labels, and small text. JagaKin features large buttons, readable cards, and straightforward actions so that aunts, cousins, grandparents, and hired helpers can join your circle and assist immediately."
          }
        }
        div(class: "faq-item") {
          h3(class: "faq-question") { "How much does JagaKin cost?" }
          p(class: "faq-answer") {
            "JagaKin is currently in its public beta testing phase on Apple TestFlight and is completely free to download and use."
          }
        }
        div(class: "faq-item") {
          h3(class: "faq-question") { "How does task delegation work?" }
          p(class: "faq-answer") {
            "Once you enter a care task (e.g., 'Give grandpa noon vitamins'), you can flag it as shared. Anyone in your care circle can claim it, or you can assign it. Once done, they mark it complete, updating your dashboard instantly and saving you a phone call."
          }
        }
      }
    }

    // 7. Call To Action Footer Block
    div(class: "section-padding text-center bg-accent text-white relative overflow-hidden") {
      div(class: "absolute inset-0 bg-[radial-gradient(circle_at_center,rgba(255,185,151,0.18)_0,transparent_60%)] pointer-events-none") {}
      div(class: "container-custom max-w-2xl relative z-10") {
        img(
          alt: "JagaKin App Icon",
          class: "w-20 h-20 rounded-2xl mx-auto mb-6 shadow-2xl border-2 border-white/20 hover:scale-[1.05] transition-transform duration-300",
          src: relativeUrl(for: "/static/assets/jagakin-icon.png", prefix: relativePrefix)
        )
        h2(class: "text-3xl font-extrabold md:text-4xl mb-4 text-white tracking-tight") {
          "Ready to lift the caregiving load?"
        }
        p(class: "text-white/85 text-lg mb-8 max-w-md mx-auto leading-relaxed") {
          "Join our public TestFlight beta today and start organizing your family's care routines together."
        }
        a(
          class: "inline-flex items-center justify-center rounded-full bg-secondary px-8 py-4 text-base font-bold text-ink no-underline shadow-xl hover:bg-secondary-dark hover:scale-[1.02] active:scale-[0.98] transition-all",
          href: "https://testflight.apple.com/join/JyGZJ7nX",
          target: "_blank"
        ) {
          span { "Join the TestFlight Beta" }
        }
      }
    }
  }
}
