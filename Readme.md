# Terraform + Docker: Local Node.js App Provisioning

This project demonstrates how to use **Terraform** with the **Docker provider** to provision a local Docker container running a custom Node.js application.

> 🔧 **Docker image**: `dhaval26/nodejs-app:latest`

---

## 🛠️ Tools & Versions

- [Terraform](https://www.terraform.io/) (v1.0+)
- [Docker](https://www.docker.com/) (Engine running locally)
- Terraform Docker Provider (`kreuzwerker/docker` v2.25.0+)

---

## 📁 Repository Structure

```bash
.
├── main.tf        # Terraform configuration
└── README.md      # This documentation
```

---

## 🚀 Getting Started

### 1. Clone the Repo

```bash
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
```

### 2. Inspect `main.tf`

```hcl
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.25.0"
    }
  }
}

provider "docker" {
  # Terraform will auto-detect your Docker host.
  # To override, set:
  # export DOCKER_HOST=unix:///var/run/docker.sock
  # or for Windows:
  # export DOCKER_HOST=npipe:////./pipe/docker_engine
}

resource "docker_image" "nodejs_app" {
  name         = "dhaval26/nodejs-app:latest"
  keep_locally = false
}

resource "docker_container" "nodejs_app" {
  name  = "tf-nodejs-app"
  image = docker_image.nodejs_app.name

  ports {
    internal = 3000
    external = 3000
  }

  # Optional: pass environment variables
  # env = [
  #   "NODE_ENV=production",
  #   "PORT=3000",
  # ]
}
```

This configuration will:

1. Pull `dhaval26/nodejs-app:latest` from Docker Hub.
2. Create and run a container named `tf-nodejs-app`.
3. Map host port `3000` → container port `3000`.

---

## ⚙️ Workflow

### A. Initialize Terraform

```bash
terraform init
```

- Downloads the Docker provider plugin.
- Validates your configuration.

### B. Preview Changes

```bash
terraform plan
```

- Shows which resources will be created.
- **No changes** are made at this step.

### C. Apply Configuration

```bash
terraform apply -auto-approve
```

- Pulls the Docker image.
- Creates and starts the container.

**Sample Output:**

```
docker_image.nodejs_app: Creating...
docker_image.nodejs_app: Creation complete after 2s [id=sha256:...]
docker_container.nodejs_app: Creating...
docker_container.nodejs_app: Creation complete after 10s [id=abcdef123456]
Apply complete! Resources: 2 added, 0 changed, 0 destroyed.
```

### D. Verify

1. **List running containers:**
   ```bash
   ```

docker ps

```

   Expected:

```

CONTAINER ID   IMAGE                          PORTS                    NAMES abcdef123456   dhaval26/nodejs-app\:latest     0.0.0.0:3000->3000/tcp   tf-nodejs-app

````

2. **View logs:**

```bash
docker logs tf-nodejs-app
````

3. **Test in browser:**

   Open 👉 [http://localhost:3000](http://localhost:3000)

---

## 🧹 Cleanup

When you’re done, remove all resources:

```bash
terraform destroy -auto-approve
```

**Sample Output:**

```
docker_container.nodejs_app: Destroying... [id=abcdef123456]
docker_container.nodejs_app: Destruction complete after 2s
docker_image.nodejs_app: Destroying... [id=sha256:...]
docker_image.nodejs_app: Destruction complete after 1s
Destroy complete! Resources: 2 destroyed.
```

---

## 🔍 Terraform State Management

- **List resources**
  ```bash
  terraform state list
  ```
- **Inspect a resource**
  ```bash
  terraform state show docker_container.nodejs_app
  ```

---

## 📖 Author & License

- **Author**: Your Name
- **GitHub**: [@your-username](https://github.com/your-username)
- **License**: MIT (see `LICENSE`)

---

> 📌 **Tip:** Feel free to add screenshots, status badges, or environment variable examples to enrich your README!

