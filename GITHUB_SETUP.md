# GitHub Setup Guide

Quick guide to push this repository to GitHub and deploy on Railway.

## Step 1: Initialize Git Repository

If you haven't already initialized git:

```bash
cd /path/to/n8n-deploy
git init
git add .
git commit -m "Initial commit: n8n Railway deployment setup"
```

## Step 2: Create GitHub Repository

1. Go to [GitHub](https://github.com) and sign in
2. Click the **"+"** icon → **"New repository"**
3. Name it `n8n-deploy` (or any name you prefer)
4. **Don't** initialize with README, .gitignore, or license (we already have these)
5. Click **"Create repository"**

## Step 3: Push to GitHub

GitHub will show you commands. Use these (replace `your-username` with your GitHub username):

```bash
git remote add origin https://github.com/your-username/n8n-deploy.git
git branch -M main
git push -u origin main
```

## Step 4: Deploy on Railway

1. **Sign in to Railway**
   - Go to [railway.app](https://railway.app)
   - Click **"Login"** → **"Login with GitHub"**
   - Authorize Railway to access your GitHub account

2. **Create New Project**
   - Click **"New Project"**
   - Select **"Deploy from GitHub repo"**
   - Choose your `n8n-deploy` repository
   - Railway will automatically detect the Dockerfile and start deploying

3. **Add PostgreSQL**
   - In your Railway project, click **"New"** → **"Plugin"**
   - Select **"Postgres"**
   - Wait for it to provision (shows as "Running")

4. **Configure Environment Variables**
   - Click on your n8n service
   - Go to **"Variables"** tab
   - Click **"New Variable"** and add each variable from `.env.example`:
     
     **Required Variables:**
     ```
     DB_TYPE=postgresdb
     DB_POSTGRESDB_URL=${Postgres.DATABASE_URL}
     N8N_HOST=0.0.0.0
     N8N_PORT=5678
     N8N_PROTOCOL=https
     PORT=5678
     WEBHOOK_URL=https://your-project.up.railway.app/
     N8N_PROXY_HOPS=1
     N8N_EXPRESS_TRUST_PROXY=true
     ```
     
     **Generate Encryption Key:**
     ```bash
     openssl rand -hex 32
     ```
     
     Then add:
     ```
     N8N_ENCRYPTION_KEY=<paste-generated-key>
     N8N_BASIC_AUTH_ACTIVE=true
     N8N_BASIC_AUTH_USER=admin
     N8N_BASIC_AUTH_PASSWORD=<your-strong-password>
     ```

5. **Get Your Domain**
   - In Railway, go to your n8n service → **"Settings"**
   - Find **"Domains"** section
   - Copy the `.up.railway.app` URL
   - Update `WEBHOOK_URL` variable to match this exact URL (with `https://` and trailing `/`)

6. **Deploy**
   - Click **"Deploy"** or Railway will auto-deploy
   - Wait for deployment to complete (2-5 minutes)
   - Check logs to ensure no errors

7. **Access Your Instance**
   - Click the domain URL or copy it to your browser
   - Enter Basic Auth credentials when prompted
   - You should see the n8n interface!

## Step 5: Automatic Deployments

Now, whenever you push changes to GitHub, Railway will automatically redeploy:

```bash
# Make changes to files
git add .
git commit -m "Update configuration"
git push
```

Railway will detect the push and redeploy automatically!

## Updating n8n Version

To update to a newer n8n version:

1. Edit `Dockerfile`:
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

3. Railway will automatically redeploy with the new version

## Troubleshooting

- **Deployment fails:** Check Railway logs for errors
- **Can't connect to database:** Verify `DB_POSTGRESDB_URL` uses `${Postgres.DATABASE_URL}`
- **Webhooks not working:** Ensure `WEBHOOK_URL` matches your Railway domain exactly

See [DEPLOYMENT_TUTORIAL.md](./DEPLOYMENT_TUTORIAL.md) for detailed troubleshooting.

## Next Steps

- Read the [complete tutorial](./DEPLOYMENT_TUTORIAL.md) for advanced configuration
- Set up Redis for queue mode (optional)
- Configure custom domain (optional)
- Set up automated backups

---

**Need Help?** Check the [README.md](./README.md) or [DEPLOYMENT_TUTORIAL.md](./DEPLOYMENT_TUTORIAL.md) for more details.
