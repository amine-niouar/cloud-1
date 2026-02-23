# Cloud-1

This project implements the automated deployment of an "Inception"-like infrastructure on a remote cloud server. The goal is to set up a fully containerized environment for running a web stack (WordPress, MariaDB/MySQL, phpMyAdmin, etc.) automatically.

## Requirements from `cloud-1.pdf`

*   **Automation**: Deployment must be fully automated using a tool like Ansible.
*   **Containerization**: Each process must run in its own container (e.g., 1 container for WordPress, 1 for the Database, 1 for phpMyAdmin).
*   **Docker Compose**: A `docker-compose.yml` file is mandatory to orchestrate the containers.
*   **Target OS**: The deployment process assumes an Ubuntu 20.04 LTS target running an SSH daemon with Python installed.
*   **Security & Networking**:
    *   Containers must communicate securely.
    *   Public access must be restricted (e.g., direct internet access to the database is strictly forbidden).
    *   HTTPS (TLS) should be utilized where possible.
    *   Proper URL redirection must be handled.
*   **Resilience & Data Persistence**:
    *   The site must restart automatically if the server reboots.
    *   All site data (images, users, posts, etc.) and database records must be persisted across reboots.
*   **Scalability**: The setup should allow for deployment across multiple instances/servers in parallel if needed.

## Tech Stack Used

*   **Infrastructure Provisioning**: Terraform (to create the cloud resources).
*   **Configuration Management**: Ansible (for automated deployment inside the server).
*   **Containerization**: Docker & Docker Compose.
*   **Services**: WordPress, MySQL/MariaDB, phpMyAdmin.

## Important Note regarding Cloud Costs

As stated in the project requirements, deployment is done on real cloud infrastructure. It is your responsibility to monitor your resources, turn off unused services, and ensure credentials/keys are not pushed to public repositories to avoid unexpected costs.

## Getting Started

1.  Provision the infrastructure using Terraform from the `./terraform` directory.
2.  Configure your variables and `.env` files (make sure these are ignored by git).
3.  Run the Ansible playbook from the `./ansible` directory to automate the configuration and deployment.
