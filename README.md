# Visual Regression Testing

A complete setup for visual regression testing with Vitest, Playwright, and React.

## 🚀 Quick Start

### Local Development
```bash
# Install dependencies
pnpm install

# Run visual regression tests locally
pnpm test:run

# Run with UI
pnpm test:ui
```

### Docker Testing (Recommended for CI/CD)
```bash
# Zero-configuration Docker testing - auto-installs & configures everything!
pnpm run test:docker         # ✅ Container auto-removes when done
pnpm run test:docker:update  # Update screenshot references

# UI testing (remember to stop when finished)
pnpm run test:docker:ui       # Starts UI at http://localhost:51204  
pnpm run test:docker:ui:stop  # Stop UI container

# First time users: Just run the test command - it handles all Docker/Colima setup automatically
```

## 🏗️ What's Included

- **Vitest 4.x** with `toMatchScreenshot` support
- **Playwright Docker containers** for consistent screenshots  
- **Automatic Docker/Colima setup** for new developers
- **React Testing Library** for component rendering
- **FancyButton component** as visual regression example

## 📸 Screenshots

Visual regression tests generate platform-specific screenshots:
- **Local**: `chromium-darwin` (your system)  
- **Docker**: `chromium-linux` (consistent across all environments)

## 🧹 Container Cleanup

**Auto-cleanup containers:**
- `pnpm run test:docker` - Runs tests and auto-removes container
- `pnpm run test:docker:update` - Updates screenshots and auto-removes container

**Manual cleanup needed:**
- `pnpm run test:docker:ui` - Starts UI server (remember to stop with `pnpm run test:docker:ui:stop`)

## 🔧 Troubleshooting

### Docker Context Issues
```bash
# Check current Docker context
docker context show

# Switch to Colima (lightweight, recommended)
docker context use colima

# Switch to Docker Desktop
docker context use default
```

### If Tests Fail to Run
```bash
# Full cleanup and restart
pnpm run docker:clean
./scripts/setup-docker.sh
```

## 🛠️ Development

```bash
# Local development server
pnpm dev

# Build for production  
pnpm build

# Run linting
pnpm lint
```

## 🎯 For New Team Members

No Docker knowledge required! Just run:
```bash
pnpm run test:docker
```

The setup script will automatically:
1. Detect your Docker environment (Docker Desktop or Colima)
2. Install Colima if needed (lightweight Docker alternative)
3. Configure everything properly
4. Run your visual regression tests

That's it! 🎉
