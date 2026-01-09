# TechDryer - Deployment Guide

## Quick Start Deployment

### Local Development Server
```bash
# Navigate to project directory
cd /home/syarifat/my_project/techdryer

# Start development server
flutter run -d web-server --web-port 8081

# Or build and serve manually
flutter build web
cd build/web
python3 -m http.server 8081
```

Access the application at: http://localhost:8081

## Production Deployment Options

### 1. Firebase Hosting (Recommended for Web)

#### Setup
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase project
firebase init hosting
```

#### Configuration (firebase.json)
```json
{
  "hosting": {
    "public": "build/web",
    "ignore": [
      "firebase.json",
      "**/.*",
      "**/node_modules/**"
    ],
    "rewrites": [
      {
        "source": "**",
        "destination": "/index.html"
      }
    ]
  }
}
```

#### Deploy
```bash
# Build Flutter web app
flutter build web

# Deploy to Firebase
firebase deploy
```

### 2. Netlify (Simple Static Hosting)

#### Method A: Drag & Drop
1. Build the web app: `flutter build web`
2. Zip the `build/web` folder
3. Go to netlify.com and drag the zip file

#### Method B: Git Integration
1. Push code to GitHub repository
2. Connect Netlify to your GitHub repo
3. Set build command: `flutter build web`
4. Set publish directory: `build/web`

#### Method C: Netlify CLI
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Build app
flutter build web

# Deploy
netlify deploy --dir=build/web --prod
```

### 3. Vercel (Next.js-like Experience)

#### Setup
```bash
# Install Vercel CLI
npm install -g vercel

# Build Flutter web app
flutter build web

# Deploy
vercel --prod
```

#### Configuration (vercel.json)
```json
{
  "buildCommand": "flutter build web",
  "outputDirectory": "build/web",
  "framework": null
}
```

### 4. GitHub Pages

#### Setup
```bash
# Build for GitHub Pages
flutter build web --base-href "/techdryer/"

# Create gh-pages branch
git checkout --orphan gh-pages
git rm -rf .
cp -r build/web/* .
git add .
git commit -m "Deploy to GitHub Pages"
git push origin gh-pages
```

#### Automation with GitHub Actions (.github/workflows/deploy.yml)
```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [ main ]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.32.8'
    
    - run: flutter build web --base-href "/techdryer/"
    
    - name: Deploy to GitHub Pages
      uses: peaceiris/actions-gh-pages@v3
      with:
        github_token: ${{ secrets.GITHUB_TOKEN }}
        publish_dir: ./build/web
```

## Mobile App Deployment

### Android (Google Play Store)

#### Prerequisites
- Android Studio installed
- Google Play Console account
- App signing key

#### Build Process
```bash
# Generate keystore (first time only)
keytool -genkey -v -keystore ~/techdryer-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias techdryer

# Configure android/key.properties
storePassword=your-store-password
keyPassword=your-key-password
keyAlias=techdryer
storeFile=/path/to/techdryer-key.jks

# Build release APK
flutter build apk --release

# Or build App Bundle (recommended)
flutter build appbundle --release
```

#### Upload to Play Store
1. Go to Google Play Console
2. Create new application
3. Upload AAB file from `build/app/outputs/bundle/release/`
4. Complete store listing and publish

### iOS (Apple App Store)

#### Prerequisites
- macOS with Xcode installed
- Apple Developer account
- iOS deployment certificate

#### Build Process
```bash
# Build iOS release
flutter build ios --release

# Open in Xcode for signing and upload
open ios/Runner.xcworkspace
```

#### Upload to App Store
1. Archive in Xcode
2. Upload to App Store Connect
3. Complete app metadata
4. Submit for review

## Container Deployment (Docker)

### Dockerfile for Web App
```dockerfile
# Build stage
FROM cirrusci/flutter:3.32.8 AS build

WORKDIR /app
COPY pubspec.* ./
RUN flutter pub get
COPY . .
RUN flutter build web

# Runtime stage
FROM nginx:alpine
COPY --from=build /app/build/web /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

### Build and Run
```bash
# Build Docker image
docker build -t techdryer-web .

# Run container
docker run -p 8080:80 techdryer-web
```

### Docker Compose (with SSL)
```yaml
version: '3.8'
services:
  techdryer:
    build: .
    container_name: techdryer-app
    restart: unless-stopped
    
  nginx:
    image: nginx:alpine
    container_name: techdryer-proxy
    restart: unless-stopped
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf
      - ./ssl:/etc/nginx/ssl
    depends_on:
      - techdryer
```

## Cloud Platform Deployment

### AWS (Amazon Web Services)

#### S3 + CloudFront
```bash
# Build app
flutter build web

# Upload to S3
aws s3 sync build/web/ s3://your-bucket-name

# Configure CloudFront distribution
# Enable CloudFront for global CDN
```

#### Elastic Beanstalk
```bash
# Create application zip
flutter build web
cd build/web
zip -r ../../techdryer.zip .

# Deploy via EB CLI
eb init
eb create techdryer-env
eb deploy
```

### Google Cloud Platform

#### Cloud Storage + CDN
```bash
# Build app
flutter build web

# Upload to Cloud Storage
gsutil -m cp -r build/web/* gs://your-bucket-name

# Enable Cloud CDN
gcloud compute backend-buckets create techdryer-backend --gcs-bucket-name=your-bucket-name
```

#### App Engine
```yaml
# app.yaml
runtime: python39

handlers:
- url: /
  static_files: build/web/index.html
  upload: build/web/index.html

- url: /(.*)
  static_files: build/web/\1
  upload: build/web/(.*)
```

### Microsoft Azure

#### Static Web Apps
```bash
# Build app
flutter build web

# Deploy via Azure CLI
az staticwebapp create \
  --name techdryer \
  --resource-group myResourceGroup \
  --location "Central US"
```

## Domain Configuration

### Custom Domain Setup
1. Purchase domain from registrar
2. Configure DNS records:
   - A record: @ → your-server-ip
   - CNAME record: www → your-domain.com
3. Setup SSL certificate (Let's Encrypt recommended)

### SSL Certificate (Let's Encrypt)
```bash
# Install certbot
sudo apt install certbot

# Get certificate
sudo certbot certonly --webroot -w /var/www/techdryer -d yourdomain.com
```

## Performance Optimization

### Web App Optimization
- Enable gzip compression
- Configure browser caching
- Use CDN for static assets
- Optimize images and fonts

### Mobile App Optimization
- Enable code shrinking
- Use ProGuard/R8 for Android
- Optimize iOS build settings
- Test on various devices

## Monitoring and Analytics

### Web Analytics
- Google Analytics integration
- User behavior tracking
- Performance monitoring

### Mobile Analytics
- Firebase Analytics
- Crash reporting
- User engagement metrics

## Backup and Recovery

### Code Backup
- Git repository with multiple remotes
- Regular backup of deployment keys
- Documentation of deployment process

### Data Backup
- Database backups (when implemented)
- Configuration backups
- SSL certificate backups

This deployment guide covers various scenarios from simple hosting to enterprise deployment solutions.
