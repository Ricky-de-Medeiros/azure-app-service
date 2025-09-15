# Azure App Service (Linux) Quickstart

This project is a minimal **Terraform quickstart** for provisioning an **Azure App Service (Linux)** hosting environment.  
It creates a resource group, an App Service plan, and a Linux Web App preconfigured with **Node.js 18 LTS** runtime.

---

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) v1.6+  
- Azure subscription & CLI authenticated (`az login`)  
- Contributor access to a resource group/subscription  

---

## Variables

Default values can be customized in `variables.tf`:

| Variable  | Default         | Description                          |
|-----------|-----------------|--------------------------------------|
| location  | `australiaeast` | Azure region to deploy resources     |
| prefix    | `rickdemo`      | Name prefix for all resource objects |

---

## Deployment

1. Initialize Terraform providers:

   ```sh
   terraform init
   ```

2. Preview Changes:

```sh
terraform plan
```

3. Apply and Create Resources:

```sh
terraform apply -auto-approve
```

You should see the default “Your App Service is up and running” page.

# Deploying a Sample App

A simple Express-based Node.js app is included under sample-node-app/.
It exposes /, /healthz, and /api/time endpoints, and serves static files from /public.

1. Build the sample app

```sh
cd sample-node-app
npm install
npm run dev   # optional: test locally at http://localhost:3000
```

2. Package for deployment

Because the Web App is configured with WEBSITE_RUN_FROM_PACKAGE=1, deploy a .zip package with production dependencies.

```sh
cd sample-node-app
rm -rf node_modules
npm ci --only=production

# create app.zip one level up
zip -r ../app.zip . -x "*.git*"
cd ..
```

Run:
```sh
prefix="rickfreeapp"
az webapp deploy \
  --resource-group $prefix-rg \
  --name $prefix-web \
  --src-path ./app.zip
```

## Cleanup

- Destroy everything to avoid ongoing charges:

```sh
terraform destroy -auto-approve
```

## Notes
Linux runtime: Node.js 20 LTS (linux_fx_version = "NODE|20-lts")

HTTPS only

WEBSITE_RUN_FROM_PACKAGE = 1 (ready for zip deployment)
