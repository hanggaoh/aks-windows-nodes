# Setup

This section covers adding a Windows node pool to your AKS cluster.

To add a Windows Server node pool to your existing AKS cluster, you can use the `az aks nodepool add` command. 

**Prerequisites:**

*   Your AKS cluster must be using the **Azure CNI** network plugin.

**Command:**

```bash
az aks nodepool add \
    --resource-group <resource-group-name> \
    --cluster-name <cluster-name> \
    --name <nodepool-name> \
    --os-type Windows \
    --os-sku Windows2022 \
    --node-vm-size Standard_D2s_v3 \
    --node-count 1
```

**Key Parameters:**

*   `--os-type`: Must be set to `Windows`.
*   `--os-sku`: Specifies the Windows Server version. You can use `Windows2019` or `Windows2022`.
*   `--node-vm-size`: Choose a VM size that is available in your region and meets your workload requirements.

After the command completes, you will have a new Windows node pool in your AKS cluster. You can verify this by running `kubectl get nodes -o wide`.

