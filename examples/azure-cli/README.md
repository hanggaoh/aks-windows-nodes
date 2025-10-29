# Azure CLI Deployment Script

This script automates the deployment of an AKS cluster with a Windows node pool using Azure CLI.

## Usage

1.  **Login to Azure:**

    ```bash
    az login
    ```

2.  **Run the script:**

    ```bash
    bash deploy.sh
    ```

The script will:

*   Create a resource group.
*   Create an AKS cluster with a Linux node pool and Azure CNI.
*   Add a Windows node pool to the cluster.
*   Configure `kubectl` to connect to your new cluster.
*   Display the cluster nodes.
