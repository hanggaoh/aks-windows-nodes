# ARM Template Deployment

This ARM template deploys an AKS cluster with a Windows node pool.

## Usage

1.  **Login to Azure:**

    ```bash
    az login
    ```

2.  **Create a resource group:**

    ```bash
    az group create --name aks-windows-rg --location eastus
    ```

3.  **Deploy the ARM template:**

    ```bash
    az deployment group create \
        --resource-group aks-windows-rg \
        --template-file azuredeploy.json \
        --parameters @azuredeploy.parameters.json
    ```

This will deploy an AKS cluster with a Linux system node pool and a Windows user node pool.

```