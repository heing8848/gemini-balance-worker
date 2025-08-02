# Deploying Gemini Balance to Cloudflare Workers

This guide explains how to deploy the Gemini Balance application to Cloudflare Workers using containerized deployment.

## Prerequisites

1. [Cloudflare account](https://dash.cloudflare.com/sign-up)
2. [Wrangler CLI](https://developers.cloudflare.com/workers/wrangler/install-and-update/) installed
3. Docker installed on your system
4. GitHub account

## Deployment Steps

### 1. Prepare Your Environment

1. Clone this repository:
   ```bash
   git clone <your-repository-url>
   cd gemini-balance
   ```

2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

### 2. Initialize Git Repository (if not already done)

If you're starting from a fresh copy of the project, you'll need to initialize a git repository:

On Unix/Linux/macOS:
```bash
./git-setup.sh
```

On Windows:
```bash
git-setup.bat
```

This will initialize the git repository and create an initial commit. Then follow the instructions in the script to create a new GitHub repository and push the code.

### 2. Configure Environment Variables

Copy the `.env.example` file to `.env` and configure your settings:

```bash
cp .env.example .env
```

Edit the `.env` file with your configuration:
- Set your Gemini API keys in `API_KEYS`
- Set your access tokens in `ALLOWED_TOKENS`
- Configure database settings (SQLite is recommended for Cloudflare deployment)

### 3. Test Locally

Before deploying, test the application locally:

```bash
# Using Docker
docker-compose up

# Or directly with Python
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

### 4. Deploy to Cloudflare Workers

1. Login to Cloudflare:
   ```bash
   wrangler login
   ```

2. Deploy the containerized application:
   ```bash
   wrangler deploy
   ```

### 5. Configure Custom Domain (Optional)

After deployment, you can configure a custom domain through the Cloudflare dashboard.

## Configuration Notes

- The application uses SQLite as the default database, which is suitable for Cloudflare deployment
- All configuration is done through environment variables
- The Dockerfile is configured to listen on the port specified by the PORT environment variable

## Troubleshooting

If you encounter issues during deployment:

1. Ensure all environment variables are properly set
2. Check that your Cloudflare account has access to Workers with containerized deployment
3. Verify that your Docker installation is working correctly

## Additional Resources

- [Cloudflare Workers Documentation](https://developers.cloudflare.com/workers/)
- [Wrangler CLI Documentation](https://developers.cloudflare.com/workers/wrangler/)