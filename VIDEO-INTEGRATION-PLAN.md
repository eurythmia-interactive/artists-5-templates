# Video Player Integration Plan

**Project:** Artists 5 Templates Design Engine  
**Date:** December 19, 2026  
**Status:** Planning Phase - Ready for Implementation  
**Estimated Time:** 2-3 hours (depending on video availability)

---

## Executive Summary

This document outlines the plan to integrate contextually appropriate video players into each of the 5 artist archetype templates. Each video will reflect the artist's personality, creative process, and narrative voice, enhancing the storytelling aspect of each template.

**Goal:** Create a cohesive video experience that feels native to each artist archetype while leveraging the existing VideoPlayer component.

---

## Overview

### Current State
- ✅ VideoPlayer component fully functional
- ✅ Cloudflare R2 integration ready
- ✅ Local video testing working
- ✅ 4 demo pages created
- ✅ Documentation complete

### What We're Adding
- 5 artist-specific video integrations
- Contextual video placement in each template
- Theme-specific video styling
- Narrative-driven video sections

---

## 1. The Sonic Architect (Musician/Producer)

**Artist:** Kael Void  
**Video Concept:** "Studio Session" - A moody, atmospheric clip showing the production process  
**Narrative Theme:** "Where sound becomes architecture"

### Video Details
- **Content:** Dark, atmospheric studio footage with synthesizers, monitors, and equipment
- **Mood:** Nocturnal, focused, rhythmic
- **Visual Style:** Low-key lighting, cyan accents matching the theme
- **Length:** 15-20 seconds (looping)

### Placement Strategy
- **Location:** After the hero section, before the featured track
- **Context:** Introduces the creative environment before showcasing the music
- **Flow:** Hero → **Video** → Featured Track → Gallery → Process

### Technical Configuration
```astro
<VideoPlayer
  src={{
    mp4: '/videos/kael-void/studio-session.mp4',
    webm: '/videos/kael-void/studio-session.webm'
  }}
  poster="/videos/kael-void/studio-session-poster.webp"
  alt="Kael Void in the studio, creating electronic music"
  autoplay={true}
  muted={true}
  loop={true}
  aspectRatio="21:9"
/>
```

### Narrative Context
```astro
<section class="studio-section">
  <p class="overline">The Process</p>
  <h2>Where Sound Becomes Architecture</h2>
  <VideoPlayer ... />
  <p class="caption">Every track begins in the dark. Layers of synthesis, rhythm, and texture built in the quiet hours.</p>
</section>
```

### Theme-Specific Styling
- Cyan accent color on hover states
- Dark overlay matching the musician theme
- Fast, snappy motion for controls (matches theme motion tokens)
- Grid pattern background integration
- Monospace typography for captions

### Design Rationale
The video serves as a visual introduction to Kael Void's creative space. The 21:9 aspect ratio creates a cinematic, widescreen feel that matches the musician's atmospheric sound. Autoplay with mute ensures the video plays immediately without disrupting the user experience, while the loop creates a hypnotic, rhythmic visual that mirrors the music itself.

---

## 2. The Canvas Curator (Painter/Fine Artist)

**Artist:** Elara Voss  
**Video Concept:** "Time-Lapse Creation" - A slow, meditative painting time-lapse  
**Narrative Theme:** "The patience of creation"

### Video Details
- **Content:** Time-lapse of an oil painting being created, from blank canvas to finished work
- **Mood:** Contemplative, patient, elegant
- **Visual Style:** Soft natural light, warm tones, gallery aesthetic
- **Length:** 45-60 seconds (manual play)

### Placement Strategy
- **Location:** After the masonry gallery, before the editorial text
- **Context:** Shows the artistic process after displaying finished works
- **Flow:** Hero → Gallery → **Video** → Editorial → Process → Manifesto

### Technical Configuration
```astro
<VideoPlayer
  src={{
    mp4: '/videos/elara-voss/painting-timelapse.mp4',
    webm: '/videos/elara-voss/painting-timelapse.webm'
  }}
  poster="/videos/elara-voss/painting-timelapse-poster.webp"
  alt="Time-lapse of Elara Voss creating an oil painting"
  autoplay={false}
  muted={false}
  loop={false}
  aspectRatio="4:3"
/>
```

### Narrative Context
```astro
<section class="process-section">
  <p class="overline">The Process</p>
  <h2>The Patience of Creation</h2>
  <p class="intro">Each painting unfolds over months. Layer upon layer of translucent glaze builds depth. Watch the journey from blank canvas to finished work.</p>
  <VideoPlayer ... />
</section>
```

### Theme-Specific Styling
- Ochre accent color on controls
- Elegant, slow motion for transitions (matches theme motion tokens)
- Framed presentation matching gallery aesthetic
- Serif typography for captions (Playfair Display)
- Soft shadows and subtle borders

### Design Rationale
The 4:3 aspect ratio references traditional canvas proportions, creating a familiar, gallery-like presentation. Manual play respects the contemplative nature of the work - viewers choose when to engage. The time-lapse format compresses months of work into minutes, revealing the patience and precision behind each piece. The warm, natural lighting creates an intimate, studio atmosphere.

---

## 3. The Spatial Illusionist (Scenographer/Stage Designer)

**Artist:** Marcus Kane  
**Video Concept:** "Stage Transformation" - A theatrical stage setup time-lapse  
**Narrative Theme:** "From blueprint to reality"

### Video Details
- **Content:** Time-lapse of a theatrical stage being built and transformed
- **Mood:** Theatrical, precise, transformative
- **Visual Style:** Blueprint overlays, technical precision, dramatic lighting
- **Length:** 20-30 seconds (looping)

### Placement Strategy
- **Location:** After the manifesto, before the process section
- **Context:** Demonstrates the transformation from design to reality
- **Flow:** Hero → Projects → Philosophy → Manifesto → **Video** → Process → Contact

### Technical Configuration
```astro
<VideoPlayer
  src={{
    mp4: '/videos/marcus-kane/stage-transformation.mp4',
    webm: '/videos/marcus-kane/stage-transformation.webm'
  }}
  poster="/videos/marcus-kane/stage-transformation-poster.webp"
  alt="Time-lapse of a theatrical stage being constructed"
  autoplay={true}
  muted={true}
  loop={true}
  aspectRatio="21:9"
/>
```

### Narrative Context
```astro
<section class="transformation-section">
  <p class="overline">The Transformation</p>
  <h2>From Blueprint to Reality</h2>
  <VideoPlayer ... />
  <p class="caption">Every joint calculated. Every sightline considered. The stage is built, then rebuilt, then built again.</p>
</section>
```

### Theme-Specific Styling
- Cyan blueprint accent color
- Technical, monospace typography (Space Mono)
- Dramatic, theatrical motion (matches theme motion tokens)
- Blueprint grid background integration
- Wide, cinematic aspect ratio emphasizing scale

### Design Rationale
The 21:9 aspect ratio creates an ultra-wide, panoramic view that emphasizes the scale and grandeur of theatrical productions. The time-lapse format shows the transformation process in action, making the invisible work of scenography visible. Autoplay with loop creates a dynamic, ever-changing backdrop that mirrors the transformative nature of stage design. The blueprint aesthetic ties the video to the technical precision of the discipline.

---

## 4. The Grid Master (Graphic Designer)

**Artist:** Yuki Tanaka  
**Video Concept:** "System in Motion" - A systematic design process animation  
**Narrative Theme:** "The grid is not a constraint. It is a liberation."

### Video Details
- **Content:** Geometric animation showing design system principles in motion
- **Mood:** Precise, systematic, brutal
- **Visual Style:** Strict grid, bold typography, Swiss design principles
- **Length:** 15-20 seconds (looping)

### Placement Strategy
- **Location:** After the first manifesto, before the case studies
- **Context:** Demonstrates the design philosophy in action
- **Flow:** Hero → Gallery → Manifesto → **Video** → Philosophy → Case Studies → Manifesto 2 → Contact

### Technical Configuration
```astro
<VideoPlayer
  src={{
    mp4: '/videos/yuki-tanaka/system-in-motion.mp4',
    webm: '/videos/yuki-tanaka/system-in-motion.webm'
  }}
  poster="/videos/yuki-tanaka/system-in-motion-poster.webp"
  alt="Geometric animation demonstrating design system principles"
  autoplay={true}
  muted={true}
  loop={true}
  aspectRatio="1:1"
/>
```

### Narrative Context
```astro
<section class="system-section">
  <p class="overline">The System</p>
  <h2>The Grid in Motion</h2>
  <VideoPlayer ... />
  <p class="caption">Every element serves the content. Nothing is decorative. The grid is the story. The story is the grid.</p>
</section>
```

### Theme-Specific Styling
- Swiss red accent color
- Bold, uppercase typography (Helvetica)
- Snappy, precise motion (matches theme motion tokens)
- Strict grid alignment
- Square format emphasizing systematic precision

### Design Rationale
The 1:1 aspect ratio creates a perfect square, embodying the systematic precision of Swiss design. The geometric animation demonstrates design principles in motion, making abstract concepts tangible. The square format is unconventional for video, which aligns with the brutalist, rule-breaking nature of the Grid Master archetype. Autoplay with loop creates a hypnotic, systematic rhythm that mirrors the designer's philosophy.

---

## 5. The Visual Archivist (Photographer/Cinematographer)

**Artist:** Ana Reyes  
**Video Concept:** "Behind the Lens" - A cinematic behind-the-scenes montage  
**Narrative Theme:** "The spaces between moments"

### Video Details
- **Content:** Cinematic montage of photography locations, behind-the-scenes footage
- **Mood:** Contemplative, narrative, archival
- **Visual Style:** Cinematic color grading, film grain, horizontal composition
- **Length:** 45-60 seconds (manual play)

### Placement Strategy
- **Location:** After the hero, before the horizontal gallery
- **Context:** Sets the mood and introduces the photographer's world
- **Flow:** Hero → **Video** → Horizontal Gallery → About → Selected Works → Manifesto → Contact

### Technical Configuration
```astro
<VideoPlayer
  src={{
    mp4: '/videos/ana-reyes/behind-the-lens.mp4',
    webm: '/videos/ana-reyes/behind-the-lens.webm'
  }}
  poster="/videos/ana-reyes/behind-the-lens-poster.webp"
  alt="Cinematic behind-the-scenes footage from Ana Reyes' photography work"
  autoplay={false}
  muted={false}
  loop={false}
  aspectRatio="21:9"
/>
```

### Narrative Context
```astro
<section class="behind-the-lens-section">
  <p class="overline">Behind the Lens</p>
  <h2>The Spaces Between Moments</h2>
  <p class="intro">I photograph the spaces between moments. Not the event itself, but the quiet that follows. Watch the world through my lens.</p>
  <VideoPlayer ... />
</section>
```

### Theme-Specific Styling
- Warm amber accent color
- Light, elegant typography (Inter)
- Slow, cinematic motion (matches theme motion tokens)
- Film grain overlay integration
- Cinematic color grading

### Design Rationale
The 21:9 aspect ratio creates a cinematic, widescreen experience that mirrors the photographer's visual style. Manual play respects the contemplative, narrative nature of the work - viewers choose when to engage with the story. The behind-the-scenes format reveals the photographer's process and perspective, creating intimacy and connection. The cinematic color grading and film grain create a cohesive visual language that extends the photographer's aesthetic into motion.

---

## Implementation Plan

### Phase 1: Video Asset Preparation (30-45 minutes)

#### 1.1 Source or Create Test Videos
- [ ] Find or create "Studio Session" video for Kael Void
- [ ] Find or create "Painting Time-lapse" video for Elara Voss
- [ ] Find or create "Stage Transformation" video for Marcus Kane
- [ ] Find or create "System in Motion" video for Yuki Tanaka
- [ ] Find or create "Behind the Lens" video for Ana Reyes

**Video Sources:**
- Stock footage sites (Pexels, Pixabay, Coverr)
- AI-generated videos (Runway, Pika, Stable Video)
- Original footage (if available)
- Abstract/geometric animations (for Yuki Tanaka)

#### 1.2 Encode Videos
```bash
# For each video, run:

# MP4 (Primary format)
ffmpeg -i input.mov \
  -c:v libx264 -preset slow -crf 22 \
  -c:a aac -b:a 128k \
  -movflags +faststart \
  output.mp4

# WebM (Fallback format)
ffmpeg -i input.mov \
  -c:v libvpx-vp9 -crf 31 -b:v 0 \
  -c:a libopus -b:a 128k \
  output.webm

# Poster image (at 10 seconds)
ffmpeg -i video.mp4 -ss 00:00:10 -vframes 1 -q:v 2 poster.webp

# Thumbnail (at 5 seconds, smaller size)
ffmpeg -i video.mp4 -ss 00:00:05 -vframes 1 -vf scale=320:-1 thumb.webp
```

#### 1.3 Organize Files
```bash
public/videos/
├── kael-void/
│   ├── studio-session.mp4
│   ├── studio-session.webm
│   ├── studio-session-poster.webp
│   └── studio-session-thumb.webp
├── elara-voss/
│   ├── painting-timelapse.mp4
│   ├── painting-timelapse.webm
│   ├── painting-timelapse-poster.webp
│   └── painting-timelapse-thumb.webp
├── marcus-kane/
│   ├── stage-transformation.mp4
│   ├── stage-transformation.webm
│   ├── stage-transformation-poster.webp
│   └── stage-transformation-thumb.webp
├── yuki-tanaka/
│   ├── system-in-motion.mp4
│   ├── system-in-motion.webm
│   ├── system-in-motion-poster.webp
│   └── system-in-motion-thumb.webp
└── ana-reyes/
    ├── behind-the-lens.mp4
    ├── behind-the-lens.webm
    ├── behind-the-lens-poster.webp
    └── behind-the-lens-thumb.webp
```

### Phase 2: Component Integration (45-60 minutes)

#### 2.1 Update Each Template Page

**For each of the 5 artist pages:**
1. Import VideoPlayer component
2. Add video section with narrative context
3. Configure VideoPlayer with appropriate settings
4. Add theme-specific styling

**Example for musician.astro:**
```astro
---
import VideoPlayer from '@components/modules/VideoPlayer.astro';
---

<!-- After hero section -->
<section class="studio-section" data-animate="fade-in">
  <div class="studio-section__inner">
    <p class="studio-section__overline">The Process</p>
    <h2 class="studio-section__title">Where Sound Becomes Architecture</h2>
    
    <VideoPlayer
      src={{
        mp4: '/videos/kael-void/studio-session.mp4',
        webm: '/videos/kael-void/studio-session.webm'
      }}
      poster="/videos/kael-void/studio-session-poster.webp"
      alt="Kael Void in the studio, creating electronic music"
      autoplay={true}
      muted={true}
      loop={true}
      aspectRatio="21:9"
    />
    
    <p class="studio-section__caption">Every track begins in the dark. Layers of synthesis, rhythm, and texture built in the quiet hours.</p>
  </div>
</section>
```

#### 2.2 Add Theme-Specific Styles

**For each theme CSS file, add video section styles:**

**musician.css:**
```css
.studio-section {
  padding: var(--space-10) var(--gutter);
  background: var(--color-bg-primary);
  position: relative;
}

.studio-section::before {
  content: '';
  position: absolute;
  inset: 0;
  background-image: var(--grid-pattern);
  background-size: var(--grid-size);
  opacity: 0.1;
  pointer-events: none;
}

.studio-section__overline {
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: var(--tracking-widest);
  text-transform: uppercase;
  color: var(--color-accent);
  margin-bottom: var(--space-4);
}

.studio-section__title {
  font-family: var(--font-display);
  font-size: var(--text-fluid-2xl);
  font-weight: var(--weight-bold);
  letter-spacing: var(--tracking-tight);
  text-transform: uppercase;
  color: var(--color-text-primary);
  margin-bottom: var(--space-7);
}

.studio-section__caption {
  font-family: var(--font-mono);
  font-size: var(--text-sm);
  color: var(--color-text-secondary);
  margin-top: var(--space-5);
  letter-spacing: var(--tracking-wide);
}
```

**Repeat similar styling for each theme, adjusting:**
- Colors (accent, text, background)
- Typography (font families, weights, tracking)
- Motion tokens (easing, duration)
- Background patterns/textures

### Phase 3: Testing & Optimization (30-45 minutes)

#### 3.1 Test Video Playback
- [ ] Test all 5 video players on desktop
- [ ] Test all 5 video players on mobile
- [ ] Verify autoplay behavior
- [ ] Verify loop behavior
- [ ] Test play/pause controls
- [ ] Test mute/unmute controls
- [ ] Verify poster images display correctly

#### 3.2 Test Responsive Behavior
- [ ] Test at 320px (mobile)
- [ ] Test at 768px (tablet)
- [ ] Test at 1024px (desktop)
- [ ] Test at 1920px (large desktop)
- [ ] Verify aspect ratios maintain correctly
- [ ] Verify video controls are accessible on all sizes

#### 3.3 Test Lazy Loading
- [ ] Verify videos don't load until scrolled into view
- [ ] Check browser network tab for lazy loading behavior
- [ ] Verify IntersectionObserver works correctly
- [ ] Test forceLoad option if needed

#### 3.4 Performance Optimization
- [ ] Check video file sizes (target: under 10MB each)
- [ ] Verify video encoding is optimized
- [ ] Check poster image sizes
- [ ] Verify lazy loading reduces initial page load
- [ ] Test page load times with videos

#### 3.5 Accessibility Testing
- [ ] Verify alt text is descriptive
- [ ] Test keyboard navigation
- [ ] Verify focus states are visible
- [ ] Test with screen reader
- [ ] Verify reduced motion preference is respected

### Phase 4: Deployment (15-30 minutes)

#### 4.1 Update Documentation
- [ ] Update VIDEO-PLAYER-INTEGRATION.md with artist-specific examples
- [ ] Update README.md with video integration status
- [ ] Update PROJECT-STATUS-REPORT.md with new features
- [ ] Add video specifications to CLOUDFLARE-R2-INTEGRATION.md

#### 4.2 Deploy to Cloudflare Pages
```bash
# Build the project
npm run build

# Deploy to Cloudflare
wrangler pages deploy dist --project-name=artists-5-templates

# Or push to GitHub for automatic deployment
git add .
git commit -m "Add artist-specific video player integrations"
git push origin main
```

#### 4.3 Post-Deployment Testing
- [ ] Test all 5 video pages on production
- [ ] Verify videos load from Cloudflare R2 (if using R2)
- [ ] Check video playback on different devices
- [ ] Verify performance metrics

---

## Video Specifications

### General Requirements
- **Format:** MP4 (H.264) + WebM (VP9) for maximum compatibility
- **Resolution:** 1920x1080 (1080p) for 16:9 and 21:9, 1080x1080 for 1:1, 1080x810 for 4:3
- **Frame Rate:** 24fps (cinematic) or 30fps (smooth motion)
- **Bitrate:** 2-5 Mbps for MP4, 1-3 Mbps for WebM
- **Audio:** AAC 128kbps for MP4, Opus 128kbps for WebM
- **File Size:** Under 10MB per video (when possible)

### Aspect Ratio Specifications
| Aspect Ratio | Resolution | Use Case |
|--------------|------------|----------|
| 21:9 | 2560x1080 | Cinematic, panoramic (Musician, Scenographer, Photographer) |
| 16:9 | 1920x1080 | Standard widescreen (not used in this plan) |
| 4:3 | 1080x810 | Traditional, gallery-like (Painter) |
| 1:1 | 1080x1080 | Square, systematic (Designer) |

### Encoding Commands

#### MP4 (Primary Format)
```bash
ffmpeg -i input.mov \
  -c:v libx264 \
  -preset slow \
  -crf 22 \
  -c:a aac \
  -b:a 128k \
  -movflags +faststart \
  -pix_fmt yuv420p \
  output.mp4
```

**Key parameters:**
- `-preset slow`: Better compression (use `medium` for faster encoding)
- `-crf 22`: Quality level (18-28, lower = better quality, 22 is a good balance)
- `-movflags +faststart`: Enables progressive download (critical for web)
- `-pix_fmt yuv420p`: Maximum browser compatibility

#### WebM (Fallback Format)
```bash
ffmpeg -i input.mov \
  -c:v libvpx-vp9 \
  -crf 31 \
  -b:v 0 \
  -c:a libopus \
  -b:a 128k \
  output.webm
```

#### Poster Image
```bash
# Generate poster from video (at 10 seconds)
ffmpeg -i video.mp4 -ss 00:00:10 -vframes 1 -q:v 2 poster.webp

# Or convert to WebP for smaller size
ffmpeg -i video.mp4 -ss 00:00:10 -vframes 1 poster.webp
```

#### Thumbnail
```bash
# Generate thumbnail (at 5 seconds, smaller size)
ffmpeg -i video.mp4 -ss 00:00:05 -vframes 1 -vf scale=320:-1 thumb.webp
```

---

## Success Criteria

### Functional Requirements
- ✅ Each video player is contextually appropriate for the artist
- ✅ Video placement enhances the narrative flow
- ✅ All videos load and play correctly
- ✅ Autoplay works where specified
- ✅ Loop works where specified
- ✅ Manual play works where specified

### Design Requirements
- ✅ Theme-specific styling is consistent
- ✅ Video controls match theme aesthetics
- ✅ Typography matches theme fonts
- ✅ Colors match theme palette
- ✅ Motion matches theme timing

### Technical Requirements
- ✅ Mobile behavior is optimized
- ✅ Responsive design works across all breakpoints
- ✅ Accessibility features work (ARIA labels, keyboard nav)
- ✅ Lazy loading works correctly
- ✅ Performance is optimal (videos under 10MB)
- ✅ Poster images display correctly

### User Experience Requirements
- ✅ Video enhances the storytelling
- ✅ Video feels native to each artist archetype
- ✅ Video doesn't disrupt the user experience
- ✅ Video loads quickly
- ✅ Video plays smoothly

---

## File Structure

### Video Assets
```
public/videos/
├── kael-void/
│   ├── studio-session.mp4          (15-20s, ~5MB)
│   ├── studio-session.webm         (15-20s, ~3MB)
│   ├── studio-session-poster.webp  (~100KB)
│   └── studio-session-thumb.webp   (~20KB)
├── elara-voss/
│   ├── painting-timelapse.mp4      (45-60s, ~8MB)
│   ├── painting-timelapse.webm     (45-60s, ~5MB)
│   ├── painting-timelapse-poster.webp (~100KB)
│   └── painting-timelapse-thumb.webp  (~20KB)
├── marcus-kane/
│   ├── stage-transformation.mp4    (20-30s, ~6MB)
│   ├── stage-transformation.webm   (20-30s, ~4MB)
│   ├── stage-transformation-poster.webp (~100KB)
│   └── stage-transformation-thumb.webp  (~20KB)
├── yuki-tanaka/
│   ├── system-in-motion.mp4        (15-20s, ~4MB)
│   ├── system-in-motion.webm       (15-20s, ~2MB)
│   ├── system-in-motion-poster.webp (~100KB)
│   └── system-in-motion-thumb.webp  (~20KB)
└── ana-reyes/
    ├── behind-the-lens.mp4         (45-60s, ~8MB)
    ├── behind-the-lens.webm        (45-60s, ~5MB)
    ├── behind-the-lens-poster.webp (~100KB)
    └── behind-the-lens-thumb.webp  (~20KB)
```

### Code Changes
```
src/
├── pages/
│   ├── musician.astro              (add video section)
│   ├── painter.astro               (add video section)
│   ├── scenographer.astro          (add video section)
│   ├── designer.astro              (add video section)
│   └── photographer.astro          (add video section)
│
└── styles/
    └── themes/
        ├── musician.css            (add video section styles)
        ├── painter.css             (add video section styles)
        ├── scenographer.css        (add video section styles)
        ├── designer.css            (add video section styles)
        └── photographer.css        (add video section styles)
```

---

## Dependencies

### Video Assets
- [ ] Test videos for each archetype (5 videos total)
- [ ] Poster images for each video (5 images)
- [ ] Thumbnails for each video (5 images)

### Technical Dependencies
- ✅ VideoPlayer component (already built)
- ✅ Cloudflare R2 or local storage (ready)
- ✅ FFmpeg for video encoding (if creating custom videos)

### Time Estimates
- **Video sourcing/creation:** 30-60 minutes
- **Video encoding:** 15-30 minutes
- **Component integration:** 45-60 minutes
- **Testing:** 30-45 minutes
- **Deployment:** 15-30 minutes
- **Total:** 2-3 hours

---

## Risk Assessment

### Low Risk
- ✅ VideoPlayer component is fully tested
- ✅ Integration pattern is straightforward
- ✅ Theme-specific styling is well-defined
- ✅ Documentation is comprehensive

### Medium Risk
- ⚠️ Finding appropriate test videos may take time
- ⚠️ Video encoding may require iteration
- ⚠️ Theme-specific styling may need refinement

### Mitigation Strategies
- Use stock footage if custom videos aren't available
- Use existing test video for all templates initially
- Iterate on styling after initial integration
- Test thoroughly before deployment

---

## Next Steps

### Immediate (This Session)
1. ✅ Review and approve this integration plan
2. [ ] Source or create test videos for each archetype
3. [ ] Encode videos using FFmpeg
4. [ ] Organize files in `/public/videos/`

### Short-Term (Next Session)
1. [ ] Import VideoPlayer in each template page
2. [ ] Add video sections with narrative context
3. [ ] Configure VideoPlayer with theme-appropriate settings
4. [ ] Add theme-specific styling to each CSS file

### Testing & Deployment
1. [ ] Test all video players across browsers
2. [ ] Verify lazy loading works correctly
3. [ ] Test mobile behavior on each page
4. [ ] Optimize video sizes for web delivery
5. [ ] Deploy to Cloudflare Pages

### Documentation
1. [ ] Update VIDEO-PLAYER-INTEGRATION.md with artist-specific examples
2. [ ] Update README.md with video integration status
3. [ ] Update PROJECT-STATUS-REPORT.md with new features
4. [ ] Add video specifications to CLOUDFLARE-R2-INTEGRATION.md

---

## Appendix

### Video Source Ideas

**For Kael Void (Musician):**
- Dark studio with synthesizers and monitors
- Close-up of hands on MIDI controller
- Atmospheric lighting with cyan accents
- Slow camera movements through studio space

**For Elara Voss (Painter):**
- Time-lapse of oil painting being created
- Close-up of brush strokes and color mixing
- Natural light streaming through studio window
- Finished painting reveal at the end

**For Marcus Kane (Scenographer):**
- Time-lapse of stage construction
- Workers building theatrical set pieces
- Lighting being rigged and tested
- Final stage reveal with dramatic lighting

**For Yuki Tanaka (Designer):**
- Geometric shapes animating on grid
- Typography moving and transforming
- Color blocks shifting in systematic patterns
- Swiss design principles in motion

**For Ana Reyes (Photographer):**
- Behind-the-scenes at photo shoots
- Cinematic montage of locations
- Photographer working with subjects
- Film grain and cinematic color grading

### Reference Links
- [VideoPlayer Component](./src/components/modules/VideoPlayer.astro)
- [Video Player Integration Guide](./VIDEO-PLAYER-INTEGRATION.md)
- [Cloudflare R2 Integration](./CLOUDFLARE-R2-INTEGRATION.md)
- [FFmpeg Documentation](https://ffmpeg.org/documentation.html)
- [Video Encoding Best Practices](https://developers.cloudflare.com/stream/uploading-videos/video-encoding-profiles/)

---

## Document Control

**Version:** 1.0  
**Created:** December 19, 2026  
**Author:** AI Assistant  
**Status:** Ready for Review  

**Revision History:**
- v1.0 (2026-12-19): Initial plan created

---

**End of Document**
