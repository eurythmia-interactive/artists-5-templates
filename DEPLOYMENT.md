# Cloudflare Pages Deployment Guide

## **Build Output Summary**

```
Total size: 960 KB (gzipped: ~200 KB)
Pages: 10 HTML files (6 artist pages + 4 video demo pages)
CSS: 5 theme-specific files (4-18 KB each)
Assets: Hashed for cache busting
Sitemap: Auto-generated
SEO: robots.txt included
Video Player: ✅ Integrated with Cloudflare R2 support
Local Videos: ✅ Test videos in /public/videos/
```

---

## **Option 1: Git Integration (Recommended)**

### **Step 1: Push to GitHub**

```bash
# Initialize git repo (if not already done)
git init
git add .
git commit -m "Phase 5: Cloudflare Pages optimization complete"

# Add remote repository
git remote add origin https://github.com/YOUR_USERNAME/artists-5-templates.git
git branch -M main
git push -u origin main
```

### **Step 2: Connect to Cloudflare Pages**

1. **Go to Cloudflare Dashboard**
   - Visit: https://dash.cloudflare.com/
   - You should already be signed in

2. **Navigate to Pages**
   - Click "Workers & Pages" in the left sidebar
   - Click "Create application"
   - Click "Pages" tab
   - Click "Connect to Git"

3. **Connect GitHub Repository**
   - Authorize Cloudflare to access your GitHub account
   - Select the `artists-5-templates` repository
   - Click "Begin setup"

4. **Configure Build Settings**
   ```
   Framework preset: None
   Build command: npm run build
   Build output directory: dist
   ```

5. **Environment Variables** (if needed)
   - No environment variables required for this project
   - All configuration is in `astro.config.mjs`

6. **Deploy**
   - Click "Save and Deploy"
   - Wait for build to complete (~30 seconds)
   - Your site will be live at: `https://artists-5-templates.pages.dev`

### **Step 3: Custom Domain (Optional)**

1. **Go to your Pages project**
   - Click "Custom domains" tab
   - Click "Set up a custom domain"

2. **Add your domain**
   - Enter your domain (e.g., `artists.example.com`)
   - Follow the DNS configuration instructions
   - Cloudflare will automatically provision SSL certificates

3. **Wait for DNS propagation**
   - Usually takes 5-15 minutes
   - Cloudflare will show a green checkmark when ready

---

## **Option 2: Direct Upload (Quick Test)**

If you want to deploy immediately without Git:

### **Step 1: Install Wrangler CLI**

```bash
npm install -g wrangler
```

### **Step 2: Login to Cloudflare**

```bash
wrangler login
```

This will open a browser window for authentication.

### **Step 3: Deploy**

```bash
# Build the project
npm run build

# Deploy to Cloudflare Pages
wrangler pages deploy dist --project-name=artists-5-templates
```

Your site will be live at: `https://artists-5-templates.pages.dev`

---

## **Option 3: Cloudflare CLI (Advanced)**

For CI/CD or automated deployments:

### **Step 1: Create API Token**

1. Go to: https://dash.cloudflare.com/profile/api-tokens
2. Click "Create Token"
3. Use template: "Edit Cloudflare Workers"
4. Save the token

### **Step 2: Set Environment Variables**

```bash
export CLOUDFLARE_API_TOKEN="your-token-here"
export CLOUDFLARE_ACCOUNT_ID="your-account-id"
```

### **Step 3: Deploy**

```bash
npm run build
wrangler pages deploy dist --project-name=artists-5-templates
```

---

## **Post-Deployment Checklist**

### **Verify Deployment**

```bash
# Check if site is live
curl -I https://artists-5-templates.pages.dev

# Expected: HTTP/2 200
# Check headers: cache-control, x-robots-tag
```

### **Test All Pages**

**Artist Pages:**
- [ ] https://artists-5-templates.pages.dev/
- [ ] https://artists-5-templates.pages.dev/musician/
- [ ] https://artists-5-templates.pages.dev/painter/
- [ ] https://artists-5-templates.pages.dev/scenographer/
- [ ] https://artists-5-templates.pages.dev/designer/
- [ ] https://artists-5-templates.pages.dev/photographer/

**Video Player Demo Pages:**
- [ ] https://artists-5-templates.pages.dev/video-demo/
- [ ] https://artists-5-templates.pages.dev/video-test/
- [ ] https://artists-5-templates.pages.dev/local-video-test/
- [ ] https://artists-5-templates.pages.dev/video-cloudflare-demo/

### **Verify SEO**

- [ ] Sitemap: https://artists-5-templates.pages.dev/sitemap-index.xml
- [ ] Robots.txt: https://artists-5-templates.pages.dev/robots.txt
- [ ] Canonical URLs present in `<head>`
- [ ] Open Graph tags present

### **Performance Test**

```bash
# Test with Lighthouse (Chrome DevTools)
# Or use PageSpeed Insights:
# https://pagespeed.web.dev/report?url=https://artists-5-templates.pages.dev/
```

**Expected scores:**
- Performance: 95-100
- Accessibility: 95-100
- Best Practices: 95-100
- SEO: 95-100

### **Cache Verification**

```bash
# Check cache headers
curl -I https://artists-5-templates.pages.dev/_astro/*.css

# Expected: Cache-Control: public, max-age=31536000, immutable
```

---

## **Cloudflare Pages Features**

### **Automatic Optimizations**

✅ **Global CDN** - Assets served from 300+ edge locations  
✅ **HTTP/3** - Latest protocol for faster connections  
✅ **Brotli compression** - Better than gzip  
✅ **Automatic HTTPS** - Free SSL certificates  
✅ **DDoS protection** - Built-in security  
✅ **Preview deployments** - Test before merging  
✅ **Rollback** - Instant revert to previous version  

### **Build Hooks**

Trigger deployments from external services:

1. Go to your Pages project
2. Click "Settings" → "Builds & deployments"
3. Copy the "Build hook URL"
4. Use it in your CI/CD pipeline

### **Environment Variables**

If you need environment-specific config:

1. Go to your Pages project
2. Click "Settings" → "Environment variables"
3. Add variables for Production/Preview/Development

---

## **Cloudflare R2 Video Deployment**

### **Overview**

The project includes a high-performance VideoPlayer component with Cloudflare R2 integration. Videos are hosted on Cloudflare R2 for zero egress fees and global CDN delivery.

### **Setup Steps**

1. **Create R2 Bucket**
   ```bash
   # Via Cloudflare Dashboard
   - Go to R2 Object Storage
   - Click "Create bucket"
   - Name: `artists-videos` (or your preferred name)
   ```

2. **Upload Videos**
   ```bash
   # Using Cloudflare Dashboard
   - Navigate to your R2 bucket
   - Click "Upload" and select video files
   - Organize in folders: /videos/artist-name/
   
   # Or using R2 CLI (rclone)
   rclone copy ./videos remote:artists-videos/videos/
   ```

3. **Configure Public Access**
   ```bash
   # Option A: Public bucket (simple)
   - Enable "Public bucket access" in bucket settings
   - Note your public URL: https://pub-xxxxx.r2.dev/your-bucket
   
   # Option B: Custom domain (recommended)
   - Go to bucket settings → Custom domains
   - Add domain: videos.yourdomain.com
   - Configure DNS and SSL
   ```

4. **Set Environment Variable**
   ```bash
   # In Cloudflare Pages dashboard
   - Go to Settings → Environment variables
   - Add: PUBLIC_R2_BASE_URL=https://pub-xxxxx.r2.dev/your-bucket
   ```

5. **Update Video URLs**
   ```astro
   <!-- In your Astro components -->
   <VideoPlayer
     src={{ 
       mp4: `${R2_BASE_URL}/videos/artist/video.mp4`,
       webm: `${R2_BASE_URL}/videos/artist/video.webm`
     }}
     poster={`${R2_BASE_URL}/videos/artist/poster.webp`}
     alt="Video description"
   />
   ```

### **Video Encoding**

For optimal performance, encode videos with FFmpeg:

```bash
# MP4 (H.264) - Primary format
ffmpeg -i input.mov \
  -c:v libx264 -preset slow -crf 22 \
  -c:a aac -b:a 128k \
  -movflags +faststart \
  output.mp4

# WebM (VP9) - Fallback format
ffmpeg -i input.mov \
  -c:v libvpx-vp9 -crf 31 -b:v 0 \
  -c:a libopus -b:a 128k \
  output.webm

# Poster image
ffmpeg -i video.mp4 -ss 00:00:10 -vframes 1 poster.webp
```

### **Testing**

Test your video player with:
- **Local videos:** http://localhost:4321/local-video-test
- **Cloudflare R2:** http://localhost:4321/video-cloudflare-demo

### **Documentation**

See `CLOUDFLARE-R2-INTEGRATION.md` for:
- Complete setup guide
- Video encoding best practices
- Performance optimization tips
- Security considerations
- Cost estimation examples

---

## **Troubleshooting**

### **Build Fails**

```bash
# Check build logs in Cloudflare dashboard
# Common issues:
# - Missing dependencies: Run `npm install` locally first
# - Node version: Cloudflare uses Node 18+ by default
# - Build command: Ensure it's `npm run build`
```

### **404 Errors**

```bash
# Check _redirects file
# Ensure all pages are in src/pages/
# Verify build output in dist/
```

### **Cache Issues**

```bash
# Purge cache in Cloudflare dashboard:
# 1. Go to your Pages project
# 2. Click "Deployments"
# 3. Click "..." on the active deployment
# 4. Click "Purge cache"
```

### **Custom Domain Not Working**

```bash
# Check DNS records:
# - Should have CNAME pointing to: artists-5-templates.pages.dev
# - Wait up to 24 hours for DNS propagation
# - Verify SSL certificate is provisioned
```

---

## **Performance Optimization Summary**

### **What We Optimized**

✅ **Zero JS frameworks** - Vanilla JS only  
✅ **Per-page CSS** - Only load needed theme  
✅ **Image optimization** - AVIF/WebP support configured  
✅ **Asset hashing** - Immutable caching  
✅ **HTML compression** - Smaller payloads  
✅ **Cache headers** - Optimal browser caching  
✅ **Sitemap** - SEO-friendly  
✅ **Semantic HTML** - Accessibility  
✅ **Video player** - Lazy loading, mobile optimization  
✅ **Cloudflare R2** - Zero egress fees for videos  

### **Bundle Sizes**

```
HTML: ~15-25 KB per page (gzipped)
CSS: ~4-18 KB per theme (gzipped)
JS: ~3-5 KB total (gzipped)
Total: ~200 KB gzipped for entire site
```

### **Lighthouse Targets**

- **Performance:** 95+ (static HTML, minimal JS)
- **Accessibility:** 95+ (semantic HTML, ARIA labels)
- **Best Practices:** 95+ (HTTPS, modern protocols)
- **SEO:** 100 (sitemap, meta tags, canonical URLs)

---

## **Deployment Commands Quick Reference**

```bash
# Local development
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Deploy to Cloudflare (if using Wrangler)
wrangler pages deploy dist --project-name=artists-5-templates

# Check build output
ls -lh dist/

# Verify sitemap
cat dist/sitemap-index.xml
```

---

## **Next Steps After Deployment**

1. **Add real content** - Replace placeholder images and text
2. **Set up analytics** - Cloudflare Analytics or Plausible
3. **Configure custom domain** - Point your domain to Cloudflare
4. **Set up monitoring** - Cloudflare Analytics dashboard
5. **Enable preview deployments** - Test branches before merging
6. **Add form backend** - For contact forms (Formspree, Netlify Forms)
7. **Configure Cloudflare R2** - Set up video storage bucket
8. **Upload videos to R2** - Encode and upload artist videos
9. **Integrate VideoPlayer** - Add video player to artist pages
10. **Test video playback** - Verify videos load and play correctly

---

## **Support & Resources**

- **Cloudflare Pages Docs:** https://developers.cloudflare.com/pages/
- **Astro Docs:** https://docs.astro.build/
- **Cloudflare Community:** https://community.cloudflare.com/
- **Video Player Integration:** See VIDEO-PLAYER-INTEGRATION.md
- **Cloudflare R2 Setup:** See CLOUDFLARE-R2-INTEGRATION.md

---

**Ready to deploy!** Choose Option 1 (Git) for the best experience, or Option 2 (Direct Upload) for a quick test.
