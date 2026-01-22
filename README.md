# n8n Deployment on Railway

This repository contains everything you need to deploy a self-hosted n8n instance on Railway using GitHub integration.

## 📚 Documentation

For a complete step-by-step tutorial, see [DEPLOYMENT_TUTORIAL.md](./DEPLOYMENT_TUTORIAL.md).

## 🚀 Quick Start

### Option 1: Deploy from GitHub (Recommended)

1. **Fork or Clone this Repository**
   ```bash
   git clone https://github.com/your-username/n8n-deploy.git
   cd n8n-deploy
   ```

2. **Push to Your GitHub Account**
   ```bash
   git remote set-url origin https://github.com/your-username/n8n-deploy.git
   git push -u origin main
   ```

3. **Connect to Railway**
   - Go to [railway.app](https://railway.app)
   - Sign in with GitHub
   - Click **"New Project"**
   - Select **"Deploy from GitHub repo"**
   - Choose this repository

4. **Add PostgreSQL Plugin**
   - In your Railway project, click **"New"** → **"Plugin"** → **"Postgres"**
   - Wait for it to provision

5. **Configure Environment Variables**
   - Go to your n8n service → **"Variables"** tab
   - Add variables from `.env.example` (see Configuration section below)
   - **Important:** Generate a new `N8N_ENCRYPTION_KEY` using:
     ```bash
     openssl rand -hex 32
     ```

6. **Deploy**
   - Railway will automatically deploy when you push to GitHub
   - Or click **"Deploy"** in the Railway dashboard
   - Wait for deployment to complete

7. **Access Your Instance**
   - Railway will provide a URL like `https://your-project.up.railway.app`
   - Access it in your browser
   - Log in with Basic Auth credentials you configured

### Option 2: One-Click Template Deployment

Railway also offers one-click templates that don't require this repository:

- [n8n Latest Version](https://railway.com/deploy/n8n-latest-version)
- [n8n V2](https://railway.com/deploy/n8n-v2)
- [n8n v2 (Postgres + Redis + Workers)](https://railway.com/deploy/n8n-v2-postgres-redis-workers)

## ⚙️ Configuration

### Required Environment Variables

Set these in Railway's service variables:

```bash
# Database
DB_TYPE=postgresdb
DB_POSTGRESDB_URL=${Postgres.DATABASE_URL}

# Network
N8N_HOST=0.0.0.0
N8N_PORT=5678
N8N_PROTOCOL=https
PORT=5678

# Webhooks (replace with your Railway domain)
WEBHOOK_URL=https://your-project.up.railway.app/
N8N_PROXY_HOPS=1
N8N_EXPRESS_TRUST_PROXY=true

# Security (generate new encryption key!)
N8N_ENCRYPTION_KEY=<generate-with-openssl-rand-hex-32>
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=admin
N8N_BASIC_AUTH_PASSWORD=<strong-password>
```

### Optional: Queue Mode with Redis

For production deployments with high concurrency:

1. Add Redis plugin in Railway
2. Add these variables:
   ```bash
   EXECUTIONS_MODE=queue
   QUEUE_BULL_REDIS_URL=${Redis.REDIS_URL}
   ```
3. Create worker services using the same Docker image

See `.env.example` for a complete list of available variables.

## 📁 Project Structure

```
n8n-deploy/
├── Dockerfile              # Docker configuration for n8n
├── railway.json            # Railway deployment configuration
├── .env.example            # Example environment variables
├── .gitignore             # Git ignore rules
├── README.md              # This file
└── DEPLOYMENT_TUTORIAL.md # Complete deployment guide
```

## 🔄 Updating n8n

### Automatic Updates

Railway will automatically redeploy when you push to GitHub. To update n8n:

1. Update the Docker image tag in `Dockerfile`:
   ```dockerfile
   FROM n8nio/n8n:latest
   # or specific version:
   # FROM n8nio/n8n:2.2.2
   ```

2. Commit and push:
   ```bash
   git add Dockerfile
   git commit -m "Update n8n to latest version"
   git push
   ```

3. Railway will automatically redeploy

### Manual Update via Railway Dashboard

1. Go to your service in Railway
2. Click **"Settings"** → **"Redeploy"**
3. Railway will pull the latest image

## 🔒 Security Best Practices

- ✅ Generate a strong `N8N_ENCRYPTION_KEY` and store it securely
- ✅ Use strong Basic Auth credentials
- ✅ Never commit `.env` files or encryption keys to Git
- ✅ Enable HTTPS (`N8N_PROTOCOL=https`)
- ✅ Regularly update n8n for security patches
- ✅ Backup your PostgreSQL database regularly

## 🐛 Troubleshooting

See the [Troubleshooting section](./DEPLOYMENT_TUTORIAL.md#troubleshooting) in the full tutorial for common issues and solutions.

Common issues:
- Database connection errors → Check `DB_POSTGRESDB_URL`
- Webhooks redirecting to localhost → Verify `WEBHOOK_URL` matches your domain
- Credentials not decrypting → Ensure `N8N_ENCRYPTION_KEY` hasn't changed

## 📖 Additional Resources

- [Complete Deployment Tutorial](./DEPLOYMENT_TUTORIAL.md) - Detailed step-by-step guide
- [Railway Documentation](https://docs.railway.app)
- [n8n Documentation](https://docs.n8n.io)
- [n8n Docker Hub](https://hub.docker.com/r/n8nio/n8n)

## 💰 Pricing

- **Free Trial:** $5 credit for new users (≈1 month)
- **Production:** ~$5-20/month depending on usage
- Pay-as-you-go pricing model

## 📝 License

This deployment configuration is provided as-is. n8n itself is licensed under the [Sustainable Use License](https://github.com/n8n-io/n8n/blob/master/LICENSE.md).

## 🤝 Contributing

Feel free to submit issues or pull requests to improve this deployment setup!

---

**Need Help?** Check the [full tutorial](./DEPLOYMENT_TUTORIAL.md) or open an issue on GitHub.
