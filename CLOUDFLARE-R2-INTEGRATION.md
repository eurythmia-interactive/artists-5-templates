# Cloudflare R2 Video Integration Guide

This guide explains how to host and serve videos from Cloudflare R2 for use with the VideoPlayer component.

## Overview

Cloudflare R2 is an S3-compatible object storage service that provides:
- Zero egress fees (no bandwidth costs)
- Global CDN delivery via Cloudflare's network
- S3-compatible API for easy integration
- Cost-effective video storage and delivery

## Setup Steps

### 1. Create an R2 Bucket

1. Log in to your Cloudflare Dashboard
2. Navigate to **R2 Object Storage**
3. Click **Create bucket**
4. Name your bucket (e.g., `artist-videos`)
5. Choose your region (closest to your audience)
6. Click **Create bucket**

### 2. Configure Public Access

By default, R2 buckets are private. To serve videos publicly:

#### Option A: Public Bucket Access (Simple)

1. Go to your bucket settings
2. Click **Settings** → **Public access**
3. Enable **Public bucket access**
4. Note your **Public bucket URL** (format: `https://pub-xxxxx.r2.dev/your-bucket-name`)

#### Option B: Custom Domain (Recommended for Production)

1. Go to your bucket settings
2. Click **Settings** → **Custom domains**
3. Click **Connect domain**
4. Enter your domain (e.g., `videos.yourdomain.com`)
5. Follow the DNS configuration steps
6. Wait for SSL certificate provisioning (usually automatic)

### 3. Upload Videos

#### Via Cloudflare Dashboard

1. Go to your R2 bucket
2. Click **Upload** or drag files into the bucket
3. Upload your video files (MP4, WebM) and poster images

#### Via R2 CLI (rclone)

```bash
# Install rclone
curl https://rclone.org/install.sh | sudo bash

# Configure rclone with R2 credentials
rclone config
# Follow prompts to add Cloudflare R2

# Upload videos
rclone copy ./local-videos remote:your-bucket-name/videos/
```

#### Via S3 API

```bash
# Using AWS CLI with R2 endpoint
aws s3 cp ./video.mp4 s3://your-bucket-name/videos/video.mp4 \
  --endpoint-url https://your-account-id.r2.cloudflarestorage.com
```

### 4. Video Encoding Best Practices

For optimal performance and compatibility:

#### MP4 (Primary Format)
```bash
# Recommended FFmpeg command for web delivery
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

Key parameters:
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
ffmpeg -i video.mp4 -ss 00:00:10 -vframes 1 -q:v 2 poster.jpg

# Or convert to WebP for smaller size
ffmpeg -i video.mp4 -ss 00:00:10 -vframes 1 poster.webp
```

#### Recommended Resolutions
- **1080p (1920x1080)**: Standard quality, good for most use cases
- **720p (1280x720)**: Lower bandwidth, good for mobile
- **4K (3840x2160)**: High quality, only if necessary (large file sizes)

### 5. File Organization

Recommended structure in your R2 bucket:

```
your-bucket-name/
├── videos/
│   ├── artist-name/
│   │   ├── video-1.mp4
│   │   ├── video-1.webm
│   │   └── video-1-poster.webp
│   │   ├── video-2.mp4
│   │   ├── video-2.webm
│   │   └── video-2-poster.webp
│   └── another-artist/
│       └── ...
└── thumbnails/
    └── ...
```

## Using Videos in Your Astro Project

### Basic Usage

```astro
---
import VideoPlayer from '@components/modules/VideoPlayer.astro';

// Cloudflare R2 URLs
const video = {
  src: {
    mp4: 'https://pub-xxxxx.r2.dev/your-bucket/videos/artist/video.mp4',
    webm: 'https://pub-xxxxx.r2.dev/your-bucket/videos/artist/video.webm',
  },
  poster: 'https://pub-xxxxx.r2.dev/your-bucket/videos/artist/video-poster.webp',
  alt: 'Video description for accessibility',
};
---

<VideoPlayer
  src={video.src}
  poster={video.poster}
  alt={video.alt}
  autoplay={false}
  muted={true}
  loop={false}
/>
```

### With Custom Domain

If you've set up a custom domain (e.g., `videos.yourdomain.com`):

```astro
---
const video = {
  src: {
    mp4: 'https://videos.yourdomain.com/artist/video.mp4',
    webm: 'https://videos.yourdomain.com/artist/video.webm',
  },
  poster: 'https://videos.yourdomain.com/artist/video-poster.webp',
  alt: 'Video description',
};
---

<VideoPlayer
  src={video.src}
  poster={video.poster}
  alt={video.alt}
/>
```

### Multiple Videos Example

```astro
---
import VideoPlayer from '@components/modules/VideoPlayer.astro';

const R2_BASE_URL = 'https://pub-xxxxx.r2.dev/your-bucket';

const videos = [
  {
    id: 'video-1',
    src: {
      mp4: `${R2_BASE_URL}/videos/artist/video-1.mp4`,
      webm: `${R2_BASE_URL}/videos/artist/video-1.webm`,
    },
    poster: `${R2_BASE_URL}/videos/artist/video-1-poster.webp`,
    alt: 'First video description',
    autoplay: true,
    muted: true,
    loop: true,
  },
  {
    id: 'video-2',
    src: {
      mp4: `${R2_BASE_URL}/videos/artist/video-2.mp4`,
      webm: `${R2_BASE_URL}/videos/artist/video-2.webm`,
    },
    poster: `${R2_BASE_URL}/videos/artist/video-2-poster.webp`,
    alt: 'Second video description',
    autoplay: false,
    muted: false,
    loop: false,
  },
];
---

{videos.map((video) => (
  <VideoPlayer
    src={video.src}
    poster={video.poster}
    alt={video.alt}
    autoplay={video.autoplay}
    muted={video.muted}
    loop={video.loop}
  />
))}
```

## Environment Variables (Recommended)

Store your R2 base URL in environment variables for easy configuration:

### 1. Create `.env` file

```bash
# .env
PUBLIC_R2_BASE_URL=https://pub-xxxxx.r2.dev/your-bucket
```

### 2. Use in Astro components

```astro
---
const R2_BASE_URL = import.meta.env.PUBLIC_R2_BASE_URL;

const video = {
  src: {
    mp4: `${R2_BASE_URL}/videos/artist/video.mp4`,
    webm: `${R2_BASE_URL}/videos/artist/video.webm`,
  },
  poster: `${R2_BASE_URL}/videos/artist/video-poster.webp`,
  alt: 'Video description',
};
---
```

### 3. Add to Cloudflare Pages

In your Cloudflare Pages dashboard:
1. Go to your project settings
2. Navigate to **Environment variables**
3. Add `PUBLIC_R2_BASE_URL` with your R2 bucket URL
4. Redeploy your site

## Performance Optimization

### 1. Enable HTTP/2 and HTTP/3

Cloudflare automatically enables HTTP/2 and HTTP/3 for R2, ensuring fast delivery.

### 2. Cache Control

Set appropriate cache headers for videos:

```bash
# Using rclone
rclone copyto ./video.mp4 remote:bucket/video.mp4 \
  --header-upload "Cache-Control: public, max-age=31536000, immutable"
```

Or configure in Cloudflare dashboard:
1. Go to **Caching** → **Cache Rules**
2. Create a rule for video files
3. Set **Cache Everything** with long TTL (e.g., 1 year)

### 3. Range Requests

R2 automatically supports HTTP Range Requests, enabling:
- Video seeking without downloading the entire file
- Adaptive bitrate streaming (if you implement it)
- Resumable downloads

### 4. Preload Strategy

For above-the-fold videos, consider preloading:

```astro
<link 
  rel="preload" 
  href="https://pub-xxxxx.r2.dev/your-bucket/videos/hero.mp4" 
  as="video" 
  type="video/mp4"
/>
```

⚠️ **Warning**: Only preload videos that will definitely be played. Preloading wastes bandwidth.

## Security Considerations

### 1. Signed URLs (Private Videos)

For private content, use signed URLs:

```javascript
// Generate signed URL (server-side)
import { getSignedUrl } from '@aws-sdk/s3-request-presigner';
import { S3Client, GetObjectCommand } from '@aws-sdk/client-s3';

const client = new S3Client({
  region: 'auto',
  endpoint: `https://${accountId}.r2.cloudflarestorage.com`,
  credentials: {
    accessKeyId: accessKeyId,
    secretAccessKey: secretAccessKey,
  },
});

const command = new GetObjectCommand({
  Bucket: 'your-bucket',
  Key: 'videos/private/video.mp4',
});

const signedUrl = await getSignedUrl(client, command, {
  expiresIn: 3600, // 1 hour
});
```

### 2. CORS Configuration

If serving videos to different domains, configure CORS:

1. Go to your R2 bucket settings
2. Click **Settings** → **CORS policy**
3. Add CORS configuration:

```json
[
  {
    "AllowedOrigins": ["https://yourdomain.com"],
    "AllowedMethods": ["GET", "HEAD"],
    "AllowedHeaders": ["*"],
    "MaxAgeSeconds": 3000
  }
]
```

### 3. Hotlink Protection

Prevent other sites from embedding your videos:

1. Go to Cloudflare dashboard
2. Navigate to **Security** → **WAF**
3. Create a firewall rule:
   - Field: `http.referer`
   - Operator: `does not contain`
   - Value: `yourdomain.com`
   - Action: `Block`

## Cost Estimation

### R2 Pricing (as of 2024)

- **Storage**: $0.015 per GB per month
- **Class A operations (writes)**: $4.50 per million
- **Class B operations (reads)**: $0.36 per million
- **Egress**: **FREE** (zero egress fees!)

### Example Calculation

For 100GB of videos with 1 million views per month:
- Storage: 100GB × $0.015 = $1.50/month
- Writes (uploading): ~100 operations × $4.50/1M = $0.00045
- Reads (serving): 1,000,000 × $0.36/1M = $0.36
- **Total: ~$1.86/month**

Compare to AWS S3 + CloudFront, which would cost ~$90/month for the same usage!

## Troubleshooting

### Video Not Loading

1. **Check URL**: Ensure the R2 URL is correct and accessible
2. **Check CORS**: If using custom domain, verify CORS is configured
3. **Check file format**: Ensure videos are properly encoded (H.264 for MP4)
4. **Check browser console**: Look for specific error messages

### Slow Video Loading

1. **Enable `faststart`**: Re-encode with `-movflags +faststart`
2. **Check file size**: Large files take longer to start playing
3. **Use CDN**: Ensure you're using Cloudflare's CDN (automatic with R2)
4. **Preload critical videos**: Use `<link rel="preload">` for hero videos

### Video Not Playing on Mobile

1. **Autoplay restrictions**: Mobile browsers block autoplay with sound
2. **Use muted autoplay**: Set `muted={true}` for autoplay on mobile
3. **User interaction**: Require user to tap play button

## Additional Resources

- [Cloudflare R2 Documentation](https://developers.cloudflare.com/r2/)
- [R2 Pricing](https://developers.cloudflare.com/r2/platform/pricing/)
- [Video Encoding Best Practices](https://developers.cloudflare.com/stream/uploading-videos/video-encoding-profiles/)
- [Astro VideoPlayer Component](./src/components/modules/VideoPlayer.astro)

## Example Project

See `src/pages/video-cloudflare-demo.astro` for a complete working example using Cloudflare R2 URLs.
