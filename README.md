# 🚀 MERN Stack End-to-End DevOps Project
**Automated CI/CD Pipeline using Jenkins, Docker, Terraform, and AWS**

---

## 🧩 Project Overview
This project showcases a complete **end-to-end DevOps pipeline** for a production-grade **MERN (MongoDB, Express.js, React, Node.js)** application.  
It demonstrates how to automate infrastructure provisioning, application deployment, and CI/CD workflows using **industry-standard tools**.

The entire process represents how modern cloud-native applications are built, tested, and deployed in real organizations.

---

## 🏗️ Technologies Used

| Category | Tool | Description |
|-----------|------|-------------|
| **Frontend** | React.js | Interactive user interface |
| **Backend** | Node.js + Express.js | RESTful APIs |
| **Database** | MongoDB | Application data storage |
| **Containerization** | Docker | Packaging and portability |
| **Infrastructure as Code (IaC)** | Terraform | Automated infrastructure setup |
| **CI/CD Automation** | Jenkins | Build, test, and deployment pipeline |
| **Configuration Management** | Ansible | Remote server automation |
| **Cloud Provider** | AWS EC2 | Application hosting |
| **Version Control** | Git + GitHub | Source code management |

---

## ⚙️ Project Architecture

**Workflow Overview:**

1. Developer pushes code to **GitHub**.
2. Jenkins detects the commit and triggers the **CI/CD pipeline**.
3. Jenkins:
   - Builds a Docker image.
   - Pushes it to **DockerHub**.
   - Triggers deployment on **AWS EC2** using **Ansible**.
4. **Terraform** provisions AWS infrastructure automatically before deployment.
5. The web app becomes live and accessible through the EC2 public IP.

---

## 🔄 CI/CD Pipeline Flow

**Step-by-step Process:**

1. **Code Integration**
   - Code is pushed to GitHub main branch.
   - Webhook triggers Jenkins build automatically.

2. **Continuous Integration (CI)**
   - Jenkins checks out the latest code.
   - Builds Docker image of the Node.js app.
   - Runs basic tests (optional).

3. **Continuous Delivery (CD)**
   - Jenkins pushes the image to **DockerHub**.
   - Ansible connects to AWS EC2 instance.
   - Pulls the latest image and runs the container.

4. **Monitoring & Logging (optional)**
   - Logs are stored in Jenkins for each build stage.
   - Application logs can be extended with monitoring tools later.

---

## ☁️ Infrastructure Automation (Terraform)

The entire AWS infrastructure is created using **Terraform**, ensuring consistency and version-controlled provisioning.

**Terraform handles:**
- EC2 instance creation  
- Security groups for ports 22 (SSH), 80 (HTTP), and 3000 (App)  
- Key pair setup  
- Automatic network configuration  

This makes the deployment **repeatable**, **scalable**, and **automated**.

---

## 🧩 Configuration Management (Ansible)

After infrastructure is ready, **Ansible** automates:
- Docker installation on EC2
- Pulling the latest image from DockerHub
- Running the container and exposing the application

This removes the need for manual SSH setup and commands.

---

## 🐳 Containerization (Docker)

The entire MERN app is containerized for portability and consistent deployments.  
Docker ensures that the same environment runs across local, staging, and production systems.

---

## 🔐 Security & Best Practices

- Secrets and credentials stored in **Jenkins Credentials Manager**  
- Sensitive files (`.env`, `.pem`, etc.) ignored via `.gitignore`  
- Access limited to necessary ports in AWS Security Groups  
- Infrastructure managed through **Terraform remote state** (can be configured with S3 + DynamoDB)

---

## 📁 Folder Structure Overview

