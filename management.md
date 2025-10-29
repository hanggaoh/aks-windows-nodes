# Management and Operations

This section covers managing and monitoring the Windows node pool.

## Upgrading the Node Image

Keeping your node image up-to-date is crucial for security and stability. You can upgrade the node image of your Windows node pool using the Azure CLI:

```bash
az aks nodepool upgrade \
    --resource-group <resource-group-name> \
    --cluster-name <cluster-name> \
    --name <nodepool-name> \
    --node-image-only
```

## Scaling the Node Pool

You can scale the number of nodes in your Windows node pool manually or by using the cluster autoscaler.

**Manual Scaling:**

```bash
az aks nodepool scale \
    --resource-group <resource-group-name> \
    --cluster-name <cluster-name> \
    --name <nodepool-name> \
    --node-count <new-node-count>
```

**Autoscaling:**

To enable the cluster autoscaler for a Windows node pool, you need to configure it with the appropriate scaling rules.

## Monitoring

Azure Monitor for containers provides comprehensive monitoring for your AKS cluster, including your Windows node pools. It collects memory and processor performance metrics from controllers, nodes, and containers.

You can enable it on your existing AKS cluster and view the collected data in the Azure portal.

## Windows Updates

AKS does not automatically apply Windows updates to your nodes. You are responsible for managing Windows updates on your nodes. You can do this by:

*   **Creating a new node pool:** Create a new Windows node pool with the latest image and migrate your workloads.
*   **Using a custom solution:** Implement a custom solution using tools like `wsus-client-pod` to apply updates to your existing nodes.

