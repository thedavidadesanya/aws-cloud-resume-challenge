# ☁️ Cloud Resume Challenge — David Adesanya

This project is my implementation of the **[Cloud Resume Challenge](https://cloudresumechallenge.dev/)** — a hands-on, end-to-end project showcasing cloud, security, and DevOps skills using AWS services.
---

## 🚀 Live Website
🌐 **[resume.adesanyadavid.com](https://resume.adesanyadavid.com)**  

Hosted securely with AWS CloudFront and S3.

---

## 🧠 Project Overview
This challenge involves building and deploying a personal resume website using **AWS** and **serverless architecture** — demonstrating both front-end and cloud engineering skills.
### Architecture Overview
- **Frontend** — HTML, CSS, and JavaScript hosted on Amazon **S3** with **CloudFront** CDN  
- **Backend** — AWS **Lambda** + **DynamoDB** used to store and update the visitor count  
- **Domain** — Custom domain managed via **Route 53**  
- **Security** — HTTPS enforced using **AWS Certificate Manager (ACM)**  
- **Infrastructure as Code (IaC)** — Built and deployed with **Terraform**  
- **CI/CD** — Automated deployment pipeline via **GitHub Actions**

---

## ⚙️ Tech Stack
| Service | Purpose |
|----------|----------|
| **Amazon S3** | Static website hosting |
| **Amazon CloudFront** | Global CDN and HTTPS |
| **AWS Lambda** | Serverless function to handle visitor count |
| **Amazon DynamoDB** | NoSQL database to store visitor count |
| **AWS IAM** | Secure permissions for Lambda |
| **Route 53** | DNS for custom domain |
| **AWS ACM** | SSL certificate for HTTPS |
| **Terraform** | Infrastructure automation |
| **GitHub Actions** | CI/CD deployment to S3 |

---

## 🧩 How It Works
1. A visitor loads the website through **CloudFront**.
2. A **Lambda Function URL** is called from JavaScript to fetch/update view counts from **DynamoDB**.
3. **Terraform** defines and provisions all AWS infrastructure automatically.
4. **GitHub Actions** automatically deploy changes to **S3** whenever updates are pushed to the main branch.

---

## 📊 Features
- ✅ Responsive front-end (mobile, tablet, desktop)
- ✅ Live visitor counter with Lambda + DynamoDB
- ✅ Custom domain and HTTPS with Route 53 + ACM
- ✅ Full Infrastructure as Code with Terraform
- ✅ CI/CD automated deployments from GitHub

---

## 🧠 Lessons Learned
- Implemented AWS serverless architecture from scratch
- Automated cloud deployments with GitHub Actions and Terraform
- Improved front-end responsiveness and design for all screen sizes
- Strengthened knowledge in IAM security and least-privilege policies

---

## 📬 Contact
**David Adesanya**  
📧 [davidace200@gmail.com](mailto:davidace200@gmail.com)  
🔗 [LinkedIn](https://www.linkedin.com/in/david-adesanya27/) | [GitHub](https://github.com/thedavidadesanya) | [Medium](https://medium.com/@davidace200)

---

⭐ *Inspired by the Cloud Resume Challenge — proving that cloud skills are best learned by building something real.*
