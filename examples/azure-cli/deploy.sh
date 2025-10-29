#!/bin/bash

# Variables
RESOURCE_GROUP="aks-windows-rg"
LOCATION="eastus"
CLUSTER_NAME="aks-windows-cluster"
WINDOWS_NODEPOOL_NAME="winpool"

# Create a resource group
az group create --name $RESOURCE_GROUP --location $LOCATION

# Create an AKS cluster with a Linux node pool and Azure CNI
az aks create \
    --resource-group $RESOURCE_GROUP \
    --name $CLUSTER_NAME \
    --node-count 1 \
    --network-plugin azure

# Add a Windows node pool to the cluster
az aks nodepool add \
    --resource-group $RESOURCE_GROUP \
    --cluster-name $CLUSTER_NAME \
    --name $WINDOWS_NODEPOOL_NAME \
    --os-type Windows \
    --os-sku Windows2022 \
    --node-vm-size Standard_D2s_v3 \
    --node-count 1

# Get credentials for the cluster
az aks get-credentials --resource-group $RESOURCE_GROUP --name $CLUSTER_NAME

# Verify the nodes
kubectl get nodes -o wide
