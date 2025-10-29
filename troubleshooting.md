# Troubleshooting

This section covers common issues and their resolutions when working with Windows node pools in AKS.

## Pods Stuck in 'ContainerCreating' State

This is a common issue and can be caused by several factors:

*   **Image Pull Issues:** The node may not be able to pull the container image. Check your image name, tag, and whether the image is accessible from the node.
*   **Resource Constraints:** The node may not have enough CPU or memory to schedule the pod. Check the node's resource utilization.
*   **Taints and Tolerations:** Ensure your pod has the correct tolerations to be scheduled on a Windows node. Windows nodes have a taint (`os=windows:NoSchedule`) that pods must tolerate.

## Node in 'NotReady' State

If a Windows node is in a `NotReady` state, it means the kubelet is not healthy. 

*   **Check Kubelet Logs:** Connect to the node and check the kubelet logs for errors.
*   **Networking:** Ensure the node has proper network connectivity to the Kubernetes control plane.
*   **Resource Pressure:** Check if the node is under heavy resource pressure (CPU, memory, or disk).

## Networking Issues

*   **Pod-to-Pod Communication:** Verify that pods on Windows nodes can communicate with each other and with pods on Linux nodes. Remember that Windows nodes use Azure CNI.
*   **External Connectivity:** Check if pods can connect to external services. This could be a sign of a network policy issue or a problem with your egress configuration.

## DNS Resolution Issues

*   **Check CoreDNS Logs:** Look at the logs for the CoreDNS pods to see if there are any errors.
*   **`resolv.conf`:** Check the `resolv.conf` file on the node and inside the pod to ensure it's pointing to the correct DNS server.

