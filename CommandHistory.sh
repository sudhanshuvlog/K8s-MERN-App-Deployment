[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# aws s3 ls
2026-04-22 00:04:25 appcomposer-wsunmzhzeye8.w1e-ap-south-1
2026-04-22 00:42:27 bucker1mumbai
2026-04-23 22:03:46 bucket291a
2026-04-22 03:58:29 buckettest12343
2026-04-21 21:25:21 cf-templates--7jpna5tyt71j-ap-south-1
2026-04-21 23:52:45 cf-templates-1baqbjv09ysfb-ap-south-1
2026-08-22 04:17:52 feedbackgfg48
2026-04-22 01:57:05 gfg-dev24
2026-04-21 22:05:48 gfg24
2026-04-21 22:48:56 gfg27
2026-04-21 22:43:40 gfg33
2026-04-21 22:03:54 gfg37
2026-04-21 22:37:32 gfg37moviebucket
2026-04-21 23:59:05 gfg40
2026-04-22 01:24:36 gfg43
2026-05-23 06:22:23 gfg43-movie-bucket
2026-08-16 05:24:33 gfg48
2026-04-22 01:27:00 gfgabcd
2026-04-22 00:48:27 gfgdevops40
2026-04-22 04:11:04 gfgworkshopday3
2026-04-30 14:41:08 mlops-loan-risk-gfg
2026-04-22 04:25:32 moviebucketsudhanshuvlog
2026-04-22 00:34:48 mybucketgfg123
2026-04-21 22:34:00 mydevops30bucket
2026-04-22 02:17:45 rekognition-video-console-demo-bom-tqswuxyxdbr8-1729578018
2026-08-21 15:15:23 sadaadsad
2026-04-22 03:45:18 t0521251
2026-04-21 21:17:31 test10082025
2026-04-22 01:41:22 test1231212211
2026-04-22 04:36:06 test28911
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# curl --silent --location "https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_$(uname -s)_amd64.tar.gz" | tar xz -C /tmp
sudo mv /tmp/eksctl /usr/local/bin
eksctl version
0.231.0
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# curl -o kubectl https://amazon-eks.s3.us-west-2.amazonaws.com/1.19.6/2021-01-05/bin/linux/amd64/kubectl
chmod +x ./kubectl
sudo mv ./kubectl /usr/local/bin
kubectl version --short --client
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 57.49M 100 57.49M   0      0 776.6k      0   01:15   01:15          4.23M
Client Version: v1.19.6-eks-49a6c0
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# eksctl create cluster --name=EKS-1 \
                      --region=ap-south-1 \
                      --zones=ap-south-1a,ap-south-1b \
                      --without-nodegroup
2026-10-10 04:12:35 [ℹ]  eksctl version 0.231.0
2026-10-10 04:12:35 [ℹ]  using region ap-south-1
2026-10-10 04:12:35 [ℹ]  subnets for ap-south-1a - public:192.168.0.0/19 private:192.168.64.0/19
2026-10-10 04:12:35 [ℹ]  subnets for ap-south-1b - public:192.168.32.0/19 private:192.168.96.0/19
2026-10-10 04:12:35 [!]  Auto Mode will be enabled by default in an upcoming release of eksctl. This means managed node groups and managed networking add-ons will no longer be created by default. To maintain current behavior, explicitly set 'autoModeConfig.enabled: false' in your cluster configuration. Learn more: https://eksctl.io/usage/auto-mode/
2026-10-10 04:12:35 [ℹ]  using Kubernetes version 1.34
2026-10-10 04:12:35 [ℹ]  creating EKS cluster "EKS-1" in "ap-south-1" region with 
2026-10-10 04:12:35 [ℹ]  if you encounter any issues, check CloudFormation console or try 'eksctl utils describe-stacks --region=ap-south-1 --cluster=EKS-1'
2026-10-10 04:12:35 [ℹ]  Kubernetes API endpoint access will use default of {publicAccess=true, privateAccess=false} for cluster "EKS-1" in "ap-south-1"
2026-10-10 04:12:35 [ℹ]  CloudWatch logging will not be enabled for cluster "EKS-1" in "ap-south-1"
2026-10-10 04:12:35 [ℹ]  you can enable it with 'eksctl utils update-cluster-logging --enable-types={SPECIFY-YOUR-LOG-TYPES-HERE (e.g. all)} --region=ap-south-1 --cluster=EKS-1'
2026-10-10 04:12:35 [ℹ]  default addons vpc-cni, kube-proxy, coredns, metrics-server were not specified, will install them as EKS addons
2026-10-10 04:12:35 [ℹ]  
2 sequential tasks: { create cluster control plane "EKS-1", 
    2 sequential sub-tasks: { 
        1 task: { create addons },
        wait for control plane to become ready,
    } 
}
2026-10-10 04:12:35 [ℹ]  building cluster stack "eksctl-EKS-1-cluster"
2026-10-10 04:12:36 [ℹ]  deploying stack "eksctl-EKS-1-cluster"
2026-10-10 04:13:06 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:13:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:14:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:15:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:16:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:17:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:18:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:19:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:20:36 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-cluster"
2026-10-10 04:20:37 [!]  recommended policies were found for "vpc-cni" addon, but since OIDC is disabled on the cluster, eksctl cannot configure the requested permissions; the recommended way to provide IAM permissions for "vpc-cni" addon is via pod identity associations; after addon creation is completed, add all recommended policies to the config file, under `addon.PodIdentityAssociations`, and run `eksctl update addon`
2026-10-10 04:20:37 [ℹ]  creating addon: vpc-cni
2026-10-10 04:20:37 [ℹ]  successfully created addon: vpc-cni
2026-10-10 04:20:37 [ℹ]  creating addon: kube-proxy
2026-10-10 04:20:37 [ℹ]  successfully created addon: kube-proxy
2026-10-10 04:20:38 [ℹ]  creating addon: coredns
2026-10-10 04:20:38 [ℹ]  successfully created addon: coredns
2026-10-10 04:22:38 [ℹ]  waiting for the control plane to become ready
2026-10-10 04:22:38 [✔]  saved kubeconfig as "/root/.kube/config"
2026-10-10 04:22:38 [ℹ]  no tasks
2026-10-10 04:22:38 [✔]  all EKS cluster resources for "EKS-1" have been created
2026-10-10 04:22:39 [ℹ]  creating addon: metrics-server
2026-10-10 04:22:39 [ℹ]  successfully created addon: metrics-server
2026-10-10 04:22:39 [ℹ]  kubectl command should work with "/root/.kube/config", try 'kubectl get nodes'
2026-10-10 04:22:39 [✔]  EKS cluster "EKS-1" in "ap-south-1" region is ready
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# eksctl utils associate-iam-oidc-provider \
    --region ap-south-1 \
    --cluster EKS-1 \
    --approve
2026-10-10 04:34:24 [ℹ]  will create IAM Open ID Connect provider for cluster "EKS-1" in "ap-south-1"
2026-10-10 04:34:24 [✔]  created IAM Open ID Connect provider for cluster "EKS-1" in "ap-south-1"
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# eksctl create nodegroup --cluster=EKS-1 \
                      --region=ap-south-1 \
                      --name=node2 \
                      --node-type=t3.medium \
                      --nodes=2 \
                      --nodes-min=2 \
                      --nodes-max=3 \
                      --node-volume-size=20 \
                      --ssh-access \
                      --ssh-public-key=DevOps \
                      --managed \
                      --asg-access \
                      --external-dns-access \
                      --full-ecr-access \
                      --appmesh-access \
                      --alb-ingress-access
2026-10-10 04:44:37 [ℹ]  will use version 1.34 for new nodegroup(s) based on control plane version
2026-10-10 04:44:38 [ℹ]  nodegroup "node2" will use "" [AmazonLinux2023/1.34]
2026-10-10 04:44:38 [ℹ]  using EC2 key pair "DevOps"
2026-10-10 04:44:38 [ℹ]  1 nodegroup (node2) was included (based on the include/exclude rules)
2026-10-10 04:44:38 [ℹ]  will create a CloudFormation stack for each of 1 managed nodegroups in cluster "EKS-1"
2026-10-10 04:44:38 [ℹ]  
2 sequential tasks: { fix cluster compatibility, 1 task: { 1 task: { create managed nodegroup "node2" } } 
}
2026-10-10 04:44:38 [ℹ]  checking cluster stack for missing resources
2026-10-10 04:44:38 [ℹ]  cluster stack has all required resources
2026-10-10 04:44:38 [ℹ]  building managed nodegroup stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:44:38 [ℹ]  deploying stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:44:38 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:45:08 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:45:49 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:46:20 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:48:13 [ℹ]  waiting for CloudFormation stack "eksctl-EKS-1-nodegroup-node2"
2026-10-10 04:48:13 [ℹ]  no tasks
2026-10-10 04:48:13 [✔]  created 0 nodegroup(s) in cluster "EKS-1"
2026-10-10 04:48:13 [ℹ]  nodegroup "node2" has 2 node(s)
2026-10-10 04:48:13 [ℹ]  node "ip-192-168-17-136.ap-south-1.compute.internal" is ready
2026-10-10 04:48:13 [ℹ]  node "ip-192-168-62-167.ap-south-1.compute.internal" is ready
2026-10-10 04:48:13 [ℹ]  waiting for at least 2 node(s) to become ready in "node2"
2026-10-10 04:48:13 [ℹ]  nodegroup "node2" has 2 node(s)
2026-10-10 04:48:13 [ℹ]  node "ip-192-168-17-136.ap-south-1.compute.internal" is ready
2026-10-10 04:48:13 [ℹ]  node "ip-192-168-62-167.ap-south-1.compute.internal" is ready
2026-10-10 04:48:13 [✔]  created 1 managed nodegroup(s) in cluster "EKS-1"
2026-10-10 04:48:13 [ℹ]  checking security group configuration for all nodegroups
2026-10-10 04:48:13 [ℹ]  all nodegroups have up-to-date cloudformation templates
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get nodes
NAME                                            STATUS   ROLES    AGE     VERSION
ip-192-168-17-136.ap-south-1.compute.internal   Ready    <none>   5m43s   v1.34.11-eks-3b4a6ca
ip-192-168-62-167.ap-south-1.compute.internal   Ready    <none>   5m46s   v1.34.11-eks-3b4a6ca
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get nodes
NAME                                            STATUS   ROLES    AGE     VERSION
ip-192-168-17-136.ap-south-1.compute.internal   Ready    <none>   6m30s   v1.34.11-eks-3b4a6ca
ip-192-168-62-167.ap-south-1.compute.internal   Ready    <none>   6m33s   v1.34.11-eks-3b4a6ca
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get ns
NAME              STATUS   AGE
default           Active   34m
kube-node-lease   Active   34m
kube-public       Active   34m
kube-system       Active   34m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods 
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods -n kube-system
NAME                              READY   STATUS    RESTARTS   AGE
aws-node-vfzt4                    2/2     Running   0          7m31s
aws-node-wmvg9                    2/2     Running   0          7m28s
coredns-ff8878f6-57mrw            1/1     Running   0          32m
coredns-ff8878f6-nnw5n            1/1     Running   0          32m
kube-proxy-45khn                  1/1     Running   0          7m28s
kube-proxy-ndwfq                  1/1     Running   0          7m31s
metrics-server-7bcb6d75c4-gl228   1/1     Running   0          30m
metrics-server-7bcb6d75c4-zb7s4   1/1     Running   0          30m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get ns
NAME              STATUS   AGE
default           Active   38m
kube-node-lease   Active   38m
kube-public       Active   38m
kube-system       Active   38m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl -n kube-system describe configmap aws-auth
Name:         aws-auth
Namespace:    kube-system
Labels:       <none>
Annotations:  <none>

Data
====
mapRoles:
----
- rolearn: arn:aws:iam::891377007663:role/eksctl-EKS-1-nodegroup-node2-NodeInstanceRole-bdsss2z9SGMn
  groups:
  - system:bootstrappers
  - system:nodes
  username: system:node:{{EC2PrivateDNSName}}

Events:  <none>
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -k "github.com/kubernetes-sigs/aws-ebs-csi-driver/deploy/kubernetes/overlays/stable/ecr/?ref=release-1.4"
serviceaccount/ebs-csi-controller-sa created
serviceaccount/ebs-csi-node-sa created
clusterrole.rbac.authorization.k8s.io/ebs-csi-node-role created
clusterrole.rbac.authorization.k8s.io/ebs-external-attacher-role created
clusterrole.rbac.authorization.k8s.io/ebs-external-provisioner-role created
clusterrole.rbac.authorization.k8s.io/ebs-external-resizer-role created
clusterrole.rbac.authorization.k8s.io/ebs-external-snapshotter-role created
clusterrolebinding.rbac.authorization.k8s.io/ebs-csi-attacher-binding created
clusterrolebinding.rbac.authorization.k8s.io/ebs-csi-node-getter-binding created
clusterrolebinding.rbac.authorization.k8s.io/ebs-csi-provisioner-binding created
clusterrolebinding.rbac.authorization.k8s.io/ebs-csi-resizer-binding created
clusterrolebinding.rbac.authorization.k8s.io/ebs-csi-snapshotter-binding created
deployment.apps/ebs-csi-controller created
daemonset.apps/ebs-csi-node created
csidriver.storage.k8s.io/ebs.csi.aws.com created
error: unable to recognize "github.com/kubernetes-sigs/aws-ebs-csi-driver/deploy/kubernetes/overlays/stable/ecr/?ref=release-1.4": no matches for kind "PodDisruptionBudget" in version "policy/v1beta1"
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods -n kube-system
NAME                                  READY   STATUS              RESTARTS   AGE
aws-node-vfzt4                        2/2     Running             0          20m
aws-node-wmvg9                        2/2     Running             0          20m
coredns-ff8878f6-57mrw                1/1     Running             0          45m
coredns-ff8878f6-nnw5n                1/1     Running             0          45m
ebs-csi-controller-86d756687f-jxv7x   0/6     ContainerCreating   0          41s
ebs-csi-controller-86d756687f-vxmqz   0/6     ContainerCreating   0          41s
ebs-csi-node-5l49d                    3/3     Running             0          41s
ebs-csi-node-whln2                    3/3     Running             0          41s
kube-proxy-45khn                      1/1     Running             0          20m
kube-proxy-ndwfq                      1/1     Running             0          20m
metrics-server-7bcb6d75c4-gl228       1/1     Running             0          43m
metrics-server-7bcb6d75c4-zb7s4       1/1     Running             0          43m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods -n kube-system
NAME                                  READY   STATUS    RESTARTS   AGE
aws-node-vfzt4                        2/2     Running   0          20m
aws-node-wmvg9                        2/2     Running   0          20m
coredns-ff8878f6-57mrw                1/1     Running   0          46m
coredns-ff8878f6-nnw5n                1/1     Running   0          46m
ebs-csi-controller-86d756687f-jxv7x   6/6     Running   0          73s
ebs-csi-controller-86d756687f-vxmqz   6/6     Running   0          73s
ebs-csi-node-5l49d                    3/3     Running   0          73s
ebs-csi-node-whln2                    3/3     Running   0          73s
kube-proxy-45khn                      1/1     Running   0          20m
kube-proxy-ndwfq                      1/1     Running   0          20m
metrics-server-7bcb6d75c4-gl228       1/1     Running   0          44m
metrics-server-7bcb6d75c4-zb7s4       1/1     Running   0          44m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# ls
 ArchitectureDiagram.png              CommandHistoryDevops43-17-05-26.sh  'Session ScreenShots'      mongo-app.yml              secret.yml         vpa.yml
 CommandHistory-EKS-Day2-hpa-vpa.sh   CommandHistoryEKS-Statefulset.sh     create-db-user-job.yaml   mongo-config.yml           setup-vpa-crd.sh   webapp-service.yml
 CommandHistory.sh                    README.md                            hpa.yaml                  mongo-express-webapp.yml   storageclass.yml
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f secret.yml 
secret/mongo-secret created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get secret
NAME           TYPE     DATA   AGE
mongo-secret   Opaque   3      5s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f storageclass.yml 
storageclass.storage.k8s.io/ebs-storage-class created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get storageclass
NAME                PROVISIONER             RECLAIMPOLICY   VOLUMEBINDINGMODE      ALLOWVOLUMEEXPANSION   AGE
ebs-storage-class   ebs.csi.aws.com         Retain          WaitForFirstConsumer   false                  5s
gp2                 kubernetes.io/aws-ebs   Delete          WaitForFirstConsumer   false                  60m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pv
No resources found
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pvc
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
No resources found in default namespace.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f mongo-app.yml 
statefulset.apps/mongo created
service/mongo created
job.batch/mongo-init created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME               READY   STATUS              RESTARTS   AGE
mongo-0            0/1     ContainerCreating   0          5s
mongo-init-4jfjn   0/1     ContainerCreating   0          5s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pvc
NAME                               STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS        VOLUMEATTRIBUTESCLASS   AGE
mongo-persistent-storage-mongo-0   Bound    pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            ebs-storage-class   <unset>                 13s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pv
NAME                                       CAPACITY   ACCESS MODES   RECLAIM POLICY   STATUS   CLAIM                                      STORAGECLASS        VOLUMEATTRIBUTESCLASS   REASON   AGE
pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-0   ebs-storage-class   <unset>                          13s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME               READY   STATUS              RESTARTS   AGE
mongo-0            1/1     Running             0          23s
mongo-1            0/1     ContainerCreating   0          8s
mongo-init-4jfjn   1/1     Running             0          23s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pvc
NAME                               STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS        VOLUMEATTRIBUTESCLASS   AGE
mongo-persistent-storage-mongo-0   Bound    pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            ebs-storage-class   <unset>                 27s
mongo-persistent-storage-mongo-1   Bound    pvc-099cfe1e-e8aa-4579-8af8-c47b19c640af   1Gi        RWO            ebs-storage-class   <unset>                 12s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pv
NAME                                       CAPACITY   ACCESS MODES   RECLAIM POLICY   STATUS   CLAIM                                      STORAGECLASS        VOLUMEATTRIBUTESCLASS   REASON   AGE
pvc-099cfe1e-e8aa-4579-8af8-c47b19c640af   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-1   ebs-storage-class   <unset>                          11s
pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-0   ebs-storage-class   <unset>                          26s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME               READY   STATUS              RESTARTS   AGE
mongo-0            1/1     Running             0          33s
mongo-1            0/1     ContainerCreating   0          18s
mongo-init-4jfjn   1/1     Running             0          33s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME               READY   STATUS      RESTARTS   AGE
mongo-0            1/1     Running     0          57s
mongo-1            1/1     Running     0          42s
mongo-2            1/1     Running     0          22s
mongo-init-4jfjn   0/1     Completed   0          57s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get storageclass
NAME                PROVISIONER             RECLAIMPOLICY   VOLUMEBINDINGMODE      ALLOWVOLUMEEXPANSION   AGE
ebs-storage-class   ebs.csi.aws.com         Retain          WaitForFirstConsumer   false                  10m
gp2                 kubernetes.io/aws-ebs   Delete          WaitForFirstConsumer   false                  71m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pvc
NAME                               STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS        VOLUMEATTRIBUTESCLASS   AGE
mongo-persistent-storage-mongo-0   Bound    pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            ebs-storage-class   <unset>                 73s
mongo-persistent-storage-mongo-1   Bound    pvc-099cfe1e-e8aa-4579-8af8-c47b19c640af   1Gi        RWO            ebs-storage-class   <unset>                 58s
mongo-persistent-storage-mongo-2   Bound    pvc-af59ed13-c3f5-49a5-8e94-e17108bd8325   1Gi        RWO            ebs-storage-class   <unset>                 38s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pv
NAME                                       CAPACITY   ACCESS MODES   RECLAIM POLICY   STATUS   CLAIM                                      STORAGECLASS        VOLUMEATTRIBUTESCLASS   REASON   AGE
pvc-099cfe1e-e8aa-4579-8af8-c47b19c640af   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-1   ebs-storage-class   <unset>                          58s
pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-0   ebs-storage-class   <unset>                          73s
pvc-af59ed13-c3f5-49a5-8e94-e17108bd8325   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-2   ebs-storage-class   <unset>                          38s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME               READY   STATUS      RESTARTS   AGE
mongo-0            1/1     Running     0          3m27s
mongo-1            1/1     Running     0          3m12s
mongo-2            1/1     Running     0          2m52s
mongo-init-4jfjn   0/1     Completed   0          3m27s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl logs mongo-init-4jfjn
Waiting for all MongoDB instances to be ready...
Waiting for mongo-0 to be reachable...
mongo-0 is reachable.
Waiting for mongo-1 to be reachable...
Waiting for mongo-1 to be reachable...
Waiting for mongo-1 to be reachable...
mongo-1 is reachable.
Waiting for mongo-2 to be reachable...
Waiting for mongo-2 to be reachable...
mongo-2 is reachable.
All MongoDB instances are reachable. Initializing replica set...
MongoDB shell version v5.0.33
connecting to: mongodb://mongo-0.mongo:27017/?compressors=disabled&gssapiServiceName=mongodb
Implicit session: session { "id" : UUID("a7d20b52-e097-4bfd-8897-609425adcb0c") }
MongoDB server version: 5.0.33
{ "ok" : 1 }
Replica set initialized. Adding other members (if not already added by initiate).
MongoDB shell version v5.0.33
connecting to: mongodb://mongo-0.mongo:27017/?compressors=disabled&gssapiServiceName=mongodb
Implicit session: session { "id" : UUID("a9ee471f-a3f1-40a3-8eec-54ad459009b1") }
MongoDB server version: 5.0.33
{
        "topologyVersion" : {
                "processId" : ObjectId("6ac9cd127e5e704d398db03b"),
                "counter" : NumberLong(3)
        },
        "ok" : 0,
        "errmsg" : "New config is rejected :: caused by :: replSetReconfig should only be run on a writable PRIMARY. Current state SECONDARY;",
        "code" : 10107,
        "codeName" : "NotWritablePrimary",
        "$clusterTime" : {
                "clusterTime" : Timestamp(1791610165, 1),
                "signature" : {
                        "hash" : BinData(0,"AAAAAAAAAAAAAAAAAAAAAAAAAAA="),
                        "keyId" : NumberLong(0)
                }
        },
        "operationTime" : Timestamp(1791610165, 1)
}
MongoDB shell version v5.0.33
connecting to: mongodb://mongo-0.mongo:27017/?compressors=disabled&gssapiServiceName=mongodb
Implicit session: session { "id" : UUID("3e0b012b-a38c-4a14-b0cc-9859889994eb") }
MongoDB server version: 5.0.33
{
        "topologyVersion" : {
                "processId" : ObjectId("6ac9cd127e5e704d398db03b"),
                "counter" : NumberLong(3)
        },
        "ok" : 0,
        "errmsg" : "New config is rejected :: caused by :: replSetReconfig should only be run on a writable PRIMARY. Current state SECONDARY;",
        "code" : 10107,
        "codeName" : "NotWritablePrimary",
        "$clusterTime" : {
                "clusterTime" : Timestamp(1791610165, 1),
                "signature" : {
                        "hash" : BinData(0,"AAAAAAAAAAAAAAAAAAAAAAAAAAA="),
                        "keyId" : NumberLong(0)
                }
        },
        "operationTime" : Timestamp(1791610165, 1)
}
Checking replica set status for full readiness...
Replica set configuration complete and all members are healthy.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME               READY   STATUS      RESTARTS   AGE
mongo-0            1/1     Running     0          8m10s
mongo-1            1/1     Running     0          7m55s
mongo-2            1/1     Running     0          7m35s
mongo-init-4jfjn   0/1     Completed   0          8m10s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f create-db-user-job.yaml 
job.batch/mongo-create-user created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                      READY   STATUS      RESTARTS   AGE
mongo-0                   1/1     Running     0          8m53s
mongo-1                   1/1     Running     0          8m38s
mongo-2                   1/1     Running     0          8m18s
mongo-create-user-pw7jl   0/1     Completed   0          4s
mongo-init-4jfjn          0/1     Completed   0          8m53s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl logs mongo-create-user-pw7jl
Waiting for primary mongo pod to be ready...
Primary pod reachable. Checking if user exists...
User does not exist. Creating admin user...
{
  ok: 1,
  '$clusterTime': {
    clusterTime: Timestamp({ t: 1791610647, i: 4 }),
    signature: {
      hash: Binary.createFromBase64('AAAAAAAAAAAAAAAAAAAAAAAAAAA=', 0),
      keyId: Long('0')
    }
  },
  operationTime: Timestamp({ t: 1791610647, i: 4 })
}
Admin user created.
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                      READY   STATUS      RESTARTS   AGE
mongo-0                   1/1     Running     0          10m
mongo-1                   1/1     Running     0          9m46s
mongo-2                   1/1     Running     0          9m26s
mongo-create-user-pw7jl   0/1     Completed   0          72s
mongo-init-4jfjn          0/1     Completed   0          10m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get svc
NAME         TYPE        CLUSTER-IP   EXTERNAL-IP   PORT(S)     AGE
kubernetes   ClusterIP   10.100.0.1   <none>        443/TCP     80m
mongo        ClusterIP   None         <none>        27017/TCP   10m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f mongo-config.yml 
configmap/mongo-config created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# ls
 ArchitectureDiagram.png              CommandHistoryDevops43-17-05-26.sh  'Session ScreenShots'      mongo-app.yml              secret.yml         vpa.yml
 CommandHistory-EKS-Day2-hpa-vpa.sh   CommandHistoryEKS-Statefulset.sh     create-db-user-job.yaml   mongo-config.yml           setup-vpa-crd.sh   webapp-service.yml
 CommandHistory.sh                    README.md                            hpa.yaml                  mongo-express-webapp.yml   storageclass.yml
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get configmap
NAME               DATA   AGE
kube-root-ca.crt   1      82m
mongo-config       1      64s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# vi secret.yml 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f secret.yml 
secret/mongo-secret configured
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f mongo-express-webapp.yml
deployment.apps/webapp-deployment created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS              RESTARTS   AGE
mongo-0                              1/1     Running             0          16m
mongo-1                              1/1     Running             0          16m
mongo-2                              1/1     Running             0          16m
mongo-create-user-pw7jl              0/1     Completed           0          8m8s
mongo-init-4jfjn                     0/1     Completed           0          16m
webapp-deployment-65cf87d5bf-7z9fw   0/1     ContainerCreating   0          5s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f webapp-service.yml 
service/webapp-service created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          17m
mongo-1                              1/1     Running     0          17m
mongo-2                              1/1     Running     0          17m
mongo-create-user-pw7jl              0/1     Completed   0          8m59s
mongo-init-4jfjn                     0/1     Completed   0          17m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          56s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get svc
NAME             TYPE           CLUSTER-IP       EXTERNAL-IP                                                                PORT(S)          AGE
kubernetes       ClusterIP      10.100.0.1       <none>                                                                     443/TCP          87m
mongo            ClusterIP      None             <none>                                                                     27017/TCP        17m
webapp-service   LoadBalancer   10.100.181.120   ada22a6c12ccb4936a0f115f1da7d454-1450234546.ap-south-1.elb.amazonaws.com   8081:31986/TCP   11s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl exec -it mongo-0 bash
kubectl exec [POD] [COMMAND] is DEPRECATED and will be removed in a future version. Use kubectl exec [POD] -- [COMMAND] instead.
root@mongo-0:/# 
root@mongo-0:/# 
root@mongo-0:/# 
root@mongo-0:/# 
root@mongo-0:/# mongosh -u admin -p redhat
Current Mongosh Log ID: 6ac9d1c2cea5cf1cf59df8a2
Connecting to:          mongodb://<credentials>@127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000&appName=mongosh+2.8.3
Using MongoDB:          5.0.33
Using Mongosh:          2.8.3

For mongosh info see: https://www.mongodb.com/docs/mongodb-shell/


To help improve our products, anonymous usage data is collected and sent to MongoDB periodically (https://www.mongodb.com/legal/privacy-policy).
You can opt-out by running the disableTelemetry() command.

------
   The server generated these startup warnings when booting
   2026-10-10T05:28:50.072+00:00: Using the XFS filesystem is strongly recommended with the WiredTiger storage engine. See http://dochub.mongodb.org/core/prodnotes-filesystem
   2026-10-10T05:28:51.032+00:00: Access control is not enabled for the database. Read and write access to data and configuration is unrestricted
   2026-10-10T05:28:51.033+00:00: You are running this process as the root user, which is not recommended
------

rs0 [direct: primary] test> rs.status()
{
  set: 'rs0',
  date: ISODate('2026-10-10T05:49:00.355Z'),
  myState: 1,
  term: Long('1'),
  syncSourceHost: '',
  syncSourceId: -1,
  heartbeatIntervalMillis: Long('2000'),
  majorityVoteCount: 2,
  writeMajorityCount: 2,
  votingMembersCount: 3,
  writableVotingMembersCount: 3,
  optimes: {
    lastCommittedOpTime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
    lastCommittedWallTime: ISODate('2026-10-10T05:48:51.139Z'),
    readConcernMajorityOpTime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
    appliedOpTime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
    durableOpTime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
    lastAppliedWallTime: ISODate('2026-10-10T05:48:51.139Z'),
    lastDurableWallTime: ISODate('2026-10-10T05:48:51.139Z')
  },
  lastStableRecoveryTimestamp: Timestamp({ t: 1791611295, i: 1 }),
  electionCandidateMetrics: {
    lastElectionReason: 'electionTimeout',
    lastElectionDate: ISODate('2026-10-10T05:29:35.726Z'),
    electionTerm: Long('1'),
    lastCommittedOpTimeAtElection: { ts: Timestamp({ t: 1791610165, i: 1 }), t: Long('-1') },
    lastSeenOpTimeAtElection: { ts: Timestamp({ t: 1791610165, i: 1 }), t: Long('-1') },
    numVotesNeeded: 2,
    priorityAtElection: 1,
    electionTimeoutMillis: Long('10000'),
    numCatchUpOps: Long('0'),
    newTermStartDate: ISODate('2026-10-10T05:29:35.778Z'),
    wMajorityWriteAvailabilityDate: ISODate('2026-10-10T05:29:36.833Z')
  },
  members: [
    {
      _id: 0,
      name: 'mongo-0.mongo:27017',
      health: 1,
      state: 1,
      stateStr: 'PRIMARY',
      uptime: 1210,
      optime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
      optimeDate: ISODate('2026-10-10T05:48:51.000Z'),
      lastAppliedWallTime: ISODate('2026-10-10T05:48:51.139Z'),
      lastDurableWallTime: ISODate('2026-10-10T05:48:51.139Z'),
      syncSourceHost: '',
      syncSourceId: -1,
      infoMessage: '',
      electionTime: Timestamp({ t: 1791610175, i: 1 }),
      electionDate: ISODate('2026-10-10T05:29:35.000Z'),
      configVersion: 1,
      configTerm: 1,
      self: true,
      lastHeartbeatMessage: ''
    },
    {
      _id: 1,
      name: 'mongo-1.mongo:27017',
      health: 1,
      state: 2,
      stateStr: 'SECONDARY',
      uptime: 1175,
      optime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
      optimeDurable: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
      optimeDate: ISODate('2026-10-10T05:48:51.000Z'),
      optimeDurableDate: ISODate('2026-10-10T05:48:51.000Z'),
      lastAppliedWallTime: ISODate('2026-10-10T05:48:51.139Z'),
      lastDurableWallTime: ISODate('2026-10-10T05:48:51.139Z'),
      lastHeartbeat: ISODate('2026-10-10T05:48:58.414Z'),
      lastHeartbeatRecv: ISODate('2026-10-10T05:48:59.895Z'),
      pingMs: Long('0'),
      lastHeartbeatMessage: '',
      syncSourceHost: 'mongo-0.mongo:27017',
      syncSourceId: 0,
      infoMessage: '',
      configVersion: 1,
      configTerm: 1
    },
    {
      _id: 2,
      name: 'mongo-2.mongo:27017',
      health: 1,
      state: 2,
      stateStr: 'SECONDARY',
      uptime: 1175,
      optime: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
      optimeDurable: { ts: Timestamp({ t: 1791611331, i: 3 }), t: Long('1') },
      optimeDate: ISODate('2026-10-10T05:48:51.000Z'),
      optimeDurableDate: ISODate('2026-10-10T05:48:51.000Z'),
      lastAppliedWallTime: ISODate('2026-10-10T05:48:51.139Z'),
      lastDurableWallTime: ISODate('2026-10-10T05:48:51.139Z'),
      lastHeartbeat: ISODate('2026-10-10T05:48:59.806Z'),
      lastHeartbeatRecv: ISODate('2026-10-10T05:48:59.293Z'),
      pingMs: Long('0'),
      lastHeartbeatMessage: '',
      syncSourceHost: 'mongo-0.mongo:27017',
      syncSourceId: 0,
      infoMessage: '',
      configVersion: 1,
      configTerm: 1
    }
  ],
  ok: 1,
  '$clusterTime': {
    clusterTime: Timestamp({ t: 1791611331, i: 3 }),
    signature: {
      hash: Binary.createFromBase64('AAAAAAAAAAAAAAAAAAAAAAAAAAA=', 0),
      keyId: Long('0')
    }
  },
  operationTime: Timestamp({ t: 1791611331, i: 3 })
}
rs0 [direct: primary] test> 

rs0 [direct: primary] test> 

rs0 [direct: primary] test> exit
root@mongo-0:/# exit
exit
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          25m
mongo-1                              1/1     Running     0          24m
mongo-2                              1/1     Running     0          24m
mongo-create-user-pw7jl              0/1     Completed   0          16m
mongo-init-4jfjn                     0/1     Completed   0          25m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          8m10s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl delete pod mongo-0
pod "mongo-0" deleted
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          7s
mongo-1                              1/1     Running     0          25m
mongo-2                              1/1     Running     0          25m
mongo-create-user-pw7jl              0/1     Completed   0          16m
mongo-init-4jfjn                     0/1     Completed   0          25m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          8m43s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl exec -it mongo-0 bash
kubectl exec [POD] [COMMAND] is DEPRECATED and will be removed in a future version. Use kubectl exec [POD] -- [COMMAND] instead.
root@mongo-0:/# mongosh -u admin -p redhat
Current Mongosh Log ID: 6ac9d31db1adad00b39df8a2
Connecting to:          mongodb://<credentials>@127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000&appName=mongosh+2.8.3
Using MongoDB:          5.0.33
Using Mongosh:          2.8.3
mongosh 2.13.0 is available for download: https://www.mongodb.com/try/download/shell

For mongosh info see: https://www.mongodb.com/docs/mongodb-shell/

------
   The server generated these startup warnings when booting
   2026-10-10T05:54:08.695+00:00: Using the XFS filesystem is strongly recommended with the WiredTiger storage engine. See http://dochub.mongodb.org/core/prodnotes-filesystem
   2026-10-10T05:54:10.206+00:00: Access control is not enabled for the database. Read and write access to data and configuration is unrestricted
   2026-10-10T05:54:10.206+00:00: You are running this process as the root user, which is not recommended
------

rs0 [direct: secondary] test> rs.status()
{
  set: 'rs0',
  date: ISODate('2026-10-10T05:54:40.355Z'),
  myState: 2,
  term: Long('2'),
  syncSourceHost: 'mongo-2.mongo:27017',
  syncSourceId: 2,
  heartbeatIntervalMillis: Long('2000'),
  majorityVoteCount: 2,
  writeMajorityCount: 2,
  votingMembersCount: 3,
  writableVotingMembersCount: 3,
  optimes: {
    lastCommittedOpTime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
    lastCommittedWallTime: ISODate('2026-10-10T05:54:36.684Z'),
    readConcernMajorityOpTime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
    appliedOpTime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
    durableOpTime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
    lastAppliedWallTime: ISODate('2026-10-10T05:54:36.684Z'),
    lastDurableWallTime: ISODate('2026-10-10T05:54:36.684Z')
  },
  lastStableRecoveryTimestamp: Timestamp({ t: 1791611636, i: 1 }),
  members: [
    {
      _id: 0,
      name: 'mongo-0.mongo:27017',
      health: 1,
      state: 2,
      stateStr: 'SECONDARY',
      uptime: 32,
      optime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
      optimeDate: ISODate('2026-10-10T05:54:36.000Z'),
      lastAppliedWallTime: ISODate('2026-10-10T05:54:36.684Z'),
      lastDurableWallTime: ISODate('2026-10-10T05:54:36.684Z'),
      syncSourceHost: 'mongo-2.mongo:27017',
      syncSourceId: 2,
      infoMessage: '',
      configVersion: 1,
      configTerm: 2,
      self: true,
      lastHeartbeatMessage: ''
    },
    {
      _id: 1,
      name: 'mongo-1.mongo:27017',
      health: 1,
      state: 1,
      stateStr: 'PRIMARY',
      uptime: 27,
      optime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
      optimeDurable: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
      optimeDate: ISODate('2026-10-10T05:54:36.000Z'),
      optimeDurableDate: ISODate('2026-10-10T05:54:36.000Z'),
      lastAppliedWallTime: ISODate('2026-10-10T05:54:36.684Z'),
      lastDurableWallTime: ISODate('2026-10-10T05:54:36.684Z'),
      lastHeartbeat: ISODate('2026-10-10T05:54:40.262Z'),
      lastHeartbeatRecv: ISODate('2026-10-10T05:54:38.720Z'),
      pingMs: Long('0'),
      lastHeartbeatMessage: '',
      syncSourceHost: '',
      syncSourceId: -1,
      infoMessage: '',
      electionTime: Timestamp({ t: 1791611626, i: 1 }),
      electionDate: ISODate('2026-10-10T05:53:46.000Z'),
      configVersion: 1,
      configTerm: 2
    },
    {
      _id: 2,
      name: 'mongo-2.mongo:27017',
      health: 1,
      state: 2,
      stateStr: 'SECONDARY',
      uptime: 27,
      optime: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
      optimeDurable: { ts: Timestamp({ t: 1791611676, i: 1 }), t: Long('2') },
      optimeDate: ISODate('2026-10-10T05:54:36.000Z'),
      optimeDurableDate: ISODate('2026-10-10T05:54:36.000Z'),
      lastAppliedWallTime: ISODate('2026-10-10T05:54:36.684Z'),
      lastDurableWallTime: ISODate('2026-10-10T05:54:36.684Z'),
      lastHeartbeat: ISODate('2026-10-10T05:54:40.262Z'),
      lastHeartbeatRecv: ISODate('2026-10-10T05:54:39.947Z'),
      pingMs: Long('0'),
      lastHeartbeatMessage: '',
      syncSourceHost: 'mongo-1.mongo:27017',
      syncSourceId: 1,
      infoMessage: '',
      configVersion: 1,
      configTerm: 2
    }
  ],
  ok: 1,
  '$clusterTime': {
    clusterTime: Timestamp({ t: 1791611676, i: 1 }),
    signature: {
      hash: Binary.createFromBase64('AAAAAAAAAAAAAAAAAAAAAAAAAAA=', 0),
      keyId: Long('0')
    }
  },
  operationTime: Timestamp({ t: 1791611676, i: 1 })
}
rs0 [direct: secondary] test> 

rs0 [direct: secondary] test> exit
root@mongo-0:/# exit
exit
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          69s
mongo-1                              1/1     Running     0          26m
mongo-2                              1/1     Running     0          26m
mongo-create-user-pw7jl              0/1     Completed   0          17m
mongo-init-4jfjn                     0/1     Completed   0          26m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          9m45s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get statefulset
NAME    READY   AGE
mongo   3/3     29m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          3m53s
mongo-1                              1/1     Running     0          29m
mongo-2                              1/1     Running     0          28m
mongo-create-user-pw7jl              0/1     Completed   0          20m
mongo-init-4jfjn                     0/1     Completed   0          29m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          12m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pv
NAME                                       CAPACITY   ACCESS MODES   RECLAIM POLICY   STATUS   CLAIM                                      STORAGECLASS        VOLUMEATTRIBUTESCLASS   REASON   AGE
pvc-099cfe1e-e8aa-4579-8af8-c47b19c640af   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-1   ebs-storage-class   <unset>                          29m
pvc-3e8bc5c3-7c78-48ca-bbd6-40949bba5f0d   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-0   ebs-storage-class   <unset>                          29m
pvc-af59ed13-c3f5-49a5-8e94-e17108bd8325   1Gi        RWO            Retain           Bound    default/mongo-persistent-storage-mongo-2   ebs-storage-class   <unset>                          28m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get deployment
NAME                READY   UP-TO-DATE   AVAILABLE   AGE
webapp-deployment   1/1     1            1           14m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods -n kube-system
NAME                                  READY   STATUS    RESTARTS   AGE
aws-node-vfzt4                        2/2     Running   0          75m
aws-node-wmvg9                        2/2     Running   0          75m
coredns-ff8878f6-57mrw                1/1     Running   0          100m
coredns-ff8878f6-nnw5n                1/1     Running   0          100m
ebs-csi-controller-86d756687f-jxv7x   6/6     Running   0          55m
ebs-csi-controller-86d756687f-vxmqz   6/6     Running   0          55m
ebs-csi-node-5l49d                    3/3     Running   0          55m
ebs-csi-node-whln2                    3/3     Running   0          55m
kube-proxy-45khn                      1/1     Running   0          75m
kube-proxy-ndwfq                      1/1     Running   0          75m
metrics-server-7bcb6d75c4-gl228       1/1     Running   0          98m
metrics-server-7bcb6d75c4-zb7s4       1/1     Running   0          98m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          7m21s
mongo-1                              1/1     Running     0          32m
mongo-2                              1/1     Running     0          32m
mongo-create-user-pw7jl              0/1     Completed   0          24m
mongo-init-4jfjn                     0/1     Completed   0          32m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          15m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f hpa.yaml 
horizontalpodautoscaler.autoscaling/my-expressapp-hpa created
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS                 MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: <unknown>/95%   1         10        0          4s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS                 MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: <unknown>/95%   1         10        0          15s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS           MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: 77%/95%   1         10        1          17s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS           MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: 77%/95%   1         10        1          45s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          10m
mongo-1                              1/1     Running     0          35m
mongo-2                              1/1     Running     0          35m
mongo-create-user-pw7jl              0/1     Completed   0          26m
mongo-init-4jfjn                     0/1     Completed   0          35m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          18m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# vi hpa.yaml 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl apply -f hpa.yaml 
horizontalpodautoscaler.autoscaling/my-expressapp-hpa configured
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          11m
mongo-1                              1/1     Running     0          36m
mongo-2                              1/1     Running     0          35m
mongo-create-user-pw7jl              0/1     Completed   0          27m
mongo-init-4jfjn                     0/1     Completed   0          36m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          19m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS           MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: 77%/70%   1         10        1          2m
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS           MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: 77%/70%   1         10        1          2m29s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS              RESTARTS   AGE
mongo-0                              1/1     Running             0          11m
mongo-1                              1/1     Running             0          36m
mongo-2                              1/1     Running             0          36m
mongo-create-user-pw7jl              0/1     Completed           0          28m
mongo-init-4jfjn                     0/1     Completed           0          37m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running             0          20m
webapp-deployment-65cf87d5bf-rks8q   0/1     ContainerCreating   0          4s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          11m
mongo-1                              1/1     Running     0          37m
mongo-2                              1/1     Running     0          36m
mongo-create-user-pw7jl              0/1     Completed   0          28m
mongo-init-4jfjn                     0/1     Completed   0          37m
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          20m
webapp-deployment-65cf87d5bf-rks8q   1/1     Running     0          16s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS           MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: 78%/70%   1         10        2          2m53s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# 
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get hpa
NAME                REFERENCE                      TARGETS           MINPODS   MAXPODS   REPLICAS   AGE
my-expressapp-hpa   Deployment/webapp-deployment   memory: 84%/70%   1         10        10         5m35s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# kubectl get pods
NAME                                 READY   STATUS      RESTARTS   AGE
mongo-0                              1/1     Running     0          14m
mongo-1                              1/1     Running     0          40m
mongo-2                              1/1     Running     0          39m
mongo-create-user-pw7jl              0/1     Completed   0          31m
mongo-init-4jfjn                     0/1     Completed   0          40m
webapp-deployment-65cf87d5bf-6jkcr   1/1     Running     0          106s
webapp-deployment-65cf87d5bf-7z9fw   1/1     Running     0          23m
webapp-deployment-65cf87d5bf-8w7fq   1/1     Running     0          2m16s
webapp-deployment-65cf87d5bf-9z7qr   1/1     Running     0          2m46s
webapp-deployment-65cf87d5bf-g44jg   1/1     Running     0          76s
webapp-deployment-65cf87d5bf-hdffj   1/1     Running     0          76s
webapp-deployment-65cf87d5bf-n2c5c   1/1     Running     0          46s
webapp-deployment-65cf87d5bf-rks8q   1/1     Running     0          3m16s
webapp-deployment-65cf87d5bf-rrwjg   1/1     Running     0          106s
webapp-deployment-65cf87d5bf-t8c8x   1/1     Running     0          46s
[root@ip-172-31-7-77 K8s-MERN-App-Deployment]# git clone https://github.com/kubernetes/autoscaler.git
cd autoscaler/vertical-pod-autoscaler/hack/
./vpa-up.sh 
Cloning into 'autoscaler'...
remote: Enumerating objects: 252296, done.
remote: Counting objects: 100% (214/214), done.
remote: Compressing objects: 100% (153/153), done.
remote: Total 252296 (delta 130), reused 61 (delta 61), pack-reused 252082 (from 3)
Receiving objects: 100% (252296/252296), 265.28 MiB | 18.33 MiB/s, done.
Resolving deltas: 100% (165049/165049), done.
HEAD is now at 238579734 Merge pull request #10339 from adrianmoisey/vpa-release-1.8-update
customresourcedefinition.apiextensions.k8s.io/verticalpodautoscalercheckpoints.autoscaling.k8s.io created
customresourcedefinition.apiextensions.k8s.io/verticalpodautoscalers.autoscaling.k8s.io created
clusterrole.rbac.authorization.k8s.io/system:metrics-reader created
clusterrole.rbac.authorization.k8s.io/system:vpa-actor created
clusterrole.rbac.authorization.k8s.io/system:vpa-status-actor created
clusterrole.rbac.authorization.k8s.io/system:vpa-checkpoint-actor created
clusterrole.rbac.authorization.k8s.io/system:evictioner created
clusterrole.rbac.authorization.k8s.io/system:vpa-updater-in-place created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-updater-in-place-binding created
clusterrolebinding.rbac.authorization.k8s.io/system:metrics-reader created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-actor created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-status-actor created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-checkpoint-actor created
clusterrole.rbac.authorization.k8s.io/system:vpa-target-reader created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-target-reader-binding created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-evictioner-binding created
serviceaccount/vpa-admission-controller created
serviceaccount/vpa-recommender created
serviceaccount/vpa-updater created
clusterrole.rbac.authorization.k8s.io/system:vpa-admission-controller created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-admission-controller created
clusterrole.rbac.authorization.k8s.io/system:vpa-status-reader created
clusterrolebinding.rbac.authorization.k8s.io/system:vpa-status-reader-binding created
role.rbac.authorization.k8s.io/system:leader-locking-vpa-updater created
rolebinding.rbac.authorization.k8s.io/system:leader-locking-vpa-updater created
role.rbac.authorization.k8s.io/system:leader-locking-vpa-recommender created
rolebinding.rbac.authorization.k8s.io/system:leader-locking-vpa-recommender created
deployment.apps/vpa-updater created
deployment.apps/vpa-recommender created
Generating certs for the VPA Admission Controller in /tmp/vpa-certs.
Certificate request self-signature ok
subject=CN=vpa-webhook.kube-system.svc
Uploading certs to the cluster.
secret/vpa-tls-certs created
Deleting /tmp/vpa-certs.
service/vpa-webhook created
deployment.apps/vpa-admission-controller created
service/vpa-webhook unchanged

kubectl apply -f vpa.yml
kubectl get vpa
eksctl delete cluster --name EKS-1
