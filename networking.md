# Networking

This section covers networking considerations for Windows nodes.

AKS offers two networking models:

*   **Kubenet:** A basic networking option where nodes get an IP address from the Azure virtual network subnet, but pods receive IPs from a logically separate address space. Network Address Translation (NAT) is used to allow pods to reach resources on the Azure virtual network.
*   **Azure CNI (Advanced):** A more advanced option where every pod gets an IP address directly from the subnet, making them directly addressable. This eliminates the need for NAT and improves performance.

## Key Considerations for Windows Node Pools

*   **Windows Server node pools must use Azure CNI.** Kubenet is not supported for Windows nodes. This is because of the complexities of routing and address management for Windows-based containers.
*   **IP Address Planning:** With Azure CNI, you need to ensure your subnet has enough IP addresses for all your nodes, pods, and other Kubernetes resources. Plan your address space carefully to avoid exhaustion.
*   **Network Policies:** Network policies are supported for Windows nodes, but the implementation differs from Linux. Windows network policies are enforced using Calico.

