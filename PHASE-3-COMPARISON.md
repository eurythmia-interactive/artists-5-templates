# Phase 3: Theme Configuration Comparison

## **The Chameleon System**

The same HTML structure, same components, completely different visual personalities — achieved entirely by swapping CSS Design Tokens via the `data-theme` attribute.

---

## **Theme Architecture**

```
BaseLayout.astro
  └── Imports base tokens (base.css, typography.css, motion.css)
  └── Includes core components (cursor, nav, preloader, transitions)

ArtistTemplateLayout.astro
  └── Extends BaseLayout
  └── Sets data-theme attribute on <html>
  └── Pages import their specific theme CSS

Page (e.g., musician.astro)
  └── Uses ArtistTemplateLayout with theme="musician"
  └── Imports @styles/themes/musician.css
  └── Composes modules (HeroMedia, GalleryMasonry, etc.)
```

---

## **Theme Comparison: Musician vs Painter**

### **MUSICIAN (The Sonic Architect)**

**Personality:** Underground, raw, energetic, nocturnal

#### **Color Palette**
```css
--color-bg-primary:    #050505;   /* Deep void black */
--color-bg-secondary:  #0A0A0A;   /* Obsidian */
--color-bg-elevated:   #111111;   /* Carbon */
--color-text-primary:  #FAFAF8;   /* Alabaster white */
--color-text-secondary: #8A8A85;  /* Warm gray */
--color-text-muted:    #4A4A46;   /* Dark warm gray */
--color-border:        #222222;   /* Iron */
--color-accent:        #00FFFF;   /* Electric cyan */
```

#### **Typography**
```css
--font-display: 'Space Grotesk', sans-serif;  /* Tight, brutalist */
--font-body:    'Inter', sans-serif;
--font-mono:    'JetBrains Mono', monospace;

--tracking-tighter: -0.06em;  /* Compressed, intense */
--tracking-tight:   -0.03em;
```

#### **Motion**
```css
--ease-primary:     cubic-bezier(0.5, 0.0, 0.1, 1.0);  /* Snappy */
--ease-interactive: cubic-bezier(0.34, 1.56, 0.64, 1.0);  /* Bouncy */

--duration-fast:      150ms;  /* Quick, staccato */
--duration-normal:    300ms;
--duration-slow:      500ms;
--duration-dramatic:  800ms;
```

#### **Special Effects**
```css
/* Grid pattern background */
background-image: linear-gradient(...), linear-gradient(...);
background-size: 40px 40px;

/* Glow effect on interactive elements */
--glow-intensity: 0 0 20px rgba(0, 255, 255, 0.3);

/* Custom scrollbar in accent color */
::-webkit-scrollbar-thumb { background: #00FFFF; }
```

#### **Component Overrides**
```css
/* Hero title: Uppercase, tight tracking */
.hero-type__title {
  text-transform: uppercase;
  letter-spacing: -0.06em;
}

/* CTA buttons with cyan glow */
.hero-media__cta {
  border-color: #00FFFF;
  color: #00FFFF;
}
.hero-media__cta:hover {
  background: #00FFFF;
  color: #050505;
  box-shadow: 0 0 20px rgba(0, 255, 255, 0.3);
}

/* Gallery captions in accent */
.gallery-masonry__caption {
  color: #00FFFF;
}
```

---

### **PAINTER (The Canvas Curator)**

**Personality:** Sophisticated, contemplative, timeless, curated

#### **Color Palette**
```css
--color-bg-primary:    #FAFAF8;   /* Alabaster white */
--color-bg-secondary:  #F5F5F3;   /* Marble */
--color-bg-elevated:   #EEEEEB;   /* Linen */
--color-text-primary:  #0A0A0A;   /* Obsidian black */
--color-text-secondary: #7A7A7A;  /* Cool gray */
--color-text-muted:    #9A9A9A;   /* Light cool gray */
--color-border:        #E0E0DC;   /* Bone */
--color-accent:        #C9A66B;   /* Muted ochre */
```

#### **Typography**
```css
--font-display: 'Playfair Display', serif;  /* Refined, elegant */
--font-body:    'Inter', sans-serif;
--font-mono:    'JetBrains Mono', monospace;

--tracking-tighter: -0.03em;  /* Looser, more elegant */
--tracking-tight:   -0.01em;
--tracking-wide:    0.06em;
--tracking-wider:   0.1em;
```

#### **Motion**
```css
--ease-primary:     cubic-bezier(0.25, 0.1, 0.25, 1.0);  /* Elegant */
--ease-interactive: cubic-bezier(0.5, 0.0, 0.1, 1.0);    /* Snappy */

--duration-fast:      300ms;   /* Slow, contemplative */
--duration-normal:    600ms;
--duration-slow:      900ms;
--duration-dramatic:  1400ms;
--duration-glacial:   3000ms;
```

#### **Special Effects**
```css
/* Subtle paper texture */
background-image: radial-gradient(
  circle at 50% 50%,
  rgba(201, 166, 107, 0.03) 0%,
  transparent 50%
);

/* Soft shadows for depth */
--shadow-soft: 0 4px 20px rgba(0, 0, 0, 0.05);
--shadow-medium: 0 8px 40px rgba(0, 0, 0, 0.08);

/* Gallery frame effect */
--frame-padding: 24px;
--frame-border: 1px solid #E0E0DC;
```

#### **Component Overrides**
```css
/* Hero title: Not uppercase, elegant serif */
.hero-type__title {
  text-transform: none;
  font-style: normal;
  font-weight: 700;
}

/* Italic accent words */
.hero-type__accent {
  font-style: italic;
  font-weight: 300;
}

/* Links with subtle underline */
a {
  border-bottom: 1px solid #E0E0DC;
}
a:hover {
  border-color: #C9A66B;
}

/* Gallery images with frame */
.gallery-masonry__image-wrapper {
  padding: 24px;
  border: 1px solid #E0E0DC;
  background: #FAFAF8;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
}

/* Drop cap in accent color */
.content-editorial__body--dropcap p:first-of-type::first-letter {
  font-family: 'Playfair Display', serif;
  font-style: italic;
  color: #C9A66B;
}
```

---

## **Side-by-Side Comparison**

| Aspect | Musician | Painter |
|--------|----------|---------|
| **Background** | `#050505` (void black) | `#FAFAF8` (alabaster white) |
| **Text** | `#FAFAF8` (white) | `#0A0A0A` (black) |
| **Accent** | `#00FFFF` (electric cyan) | `#C9A66B` (muted ochre) |
| **Display Font** | Space Grotesk (brutalist) | Playfair Display (serif) |
| **Title Case** | UPPERCASE | Sentence case |
| **Tracking** | `-0.06em` (compressed) | `-0.03em` (elegant) |
| **Motion Speed** | Fast (150-800ms) | Slow (300-1400ms) |
| **Easing** | Snappy, bouncy | Elegant, graceful |
| **Texture** | Grid pattern | Paper texture |
| **Borders** | Glow effects | Soft shadows |
| **Links** | Cyan glow on hover | Underline color change |
| **Gallery** | Cyan captions, glow borders | Framed images, shadows |

---

## **All 5 Themes Summary**

### **1. Musician (Sonic Architect)**
- **Vibe:** Underground, raw, energetic
- **Colors:** Deep blacks + electric cyan
- **Typography:** Space Grotesk, uppercase, compressed
- **Motion:** Fast, snappy, pulse-like
- **Effects:** Grid background, glow effects

### **2. Painter (Canvas Curator)**
- **Vibe:** Sophisticated, contemplative, timeless
- **Colors:** Gallery whites + muted ochre
- **Typography:** Playfair Display serif, sentence case
- **Motion:** Slow, elegant, graceful
- **Effects:** Paper texture, soft shadows, framed images

### **3. Scenographer (Spatial Illusionist)**
- **Vibe:** Theatrical, architectural, visionary
- **Colors:** Deep navy + cyan blueprint
- **Typography:** Space Mono, uppercase, wide tracking
- **Motion:** Dramatic, theatrical reveals
- **Effects:** Blueprint grid, cyan glow

### **4. Designer (Grid Master)**
- **Vibe:** Brutalist, systematic, uncompromising
- **Colors:** Pure white + Swiss red
- **Typography:** Helvetica, uppercase, bold
- **Motion:** Snappy, precise, grid-aligned
- **Effects:** Bold black borders, red accents

### **5. Photographer (Visual Archivist)**
- **Vibe:** Cinematic, narrative, archival
- **Colors:** Near-black + warm amber
- **Typography:** Inter, light weight, clean
- **Motion:** Slow, cinematic pans
- **Effects:** Film grain overlay, subtle vignette

---

## **How It Works**

### **1. Theme Selection**
```astro
<!-- In musician.astro -->
<ArtistTemplateLayout theme="musician" ...>
```

### **2. CSS Import**
```astro
<!-- Only the musician theme CSS is loaded -->
import '@styles/themes/musician.css';
```

### **3. Attribute Injection**
```html
<!-- ArtistTemplateLayout sets this -->
<html data-theme="musician">
```

### **4. Token Override**
```css
/* In musician.css */
:root[data-theme="musician"] {
  --color-bg-primary: #050505;
  --color-accent: #00FFFF;
  --font-display: 'Space Grotesk', sans-serif;
  --ease-primary: var(--ease-snappy);
  --duration-normal: 300ms;
}
```

### **5. Component Styling**
```css
/* Theme-specific component overrides */
[data-theme="musician"] .hero-type__title {
  text-transform: uppercase;
  letter-spacing: -0.06em;
}

[data-theme="musician"] .hero-media__cta {
  border-color: var(--color-accent);
  color: var(--color-accent);
}
```

---

## **Performance Benefits**

1. **Zero JS for theming:** All theme switching is CSS-based
2. **Per-page CSS:** Each page only loads its own theme (not all 5)
3. **No runtime overhead:** Themes are resolved at build time
4. **Cache-friendly:** Static CSS files with proper hashing
5. **GPU-accelerated:** All animations use transform/opacity only

---

## **Key Architectural Decisions**

1. **Semantic tokens over raw values:** Components reference `--color-bg-primary`, not `#050505`
2. **Theme-scoped overrides:** Each theme uses `:root[data-theme="xxx"]` selectors
3. **Component-level customization:** Themes can override specific component styles
4. **Motion dictionary inheritance:** Themes override semantic easing, not raw curves
5. **Per-page CSS imports:** Ensures minimal bundle size per page

---

**Phase 3 Complete.** Ready for Phase 4: Assembling the 5 Archetypes.
