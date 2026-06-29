# Cloud Architecture Patterns

## AWS Three-Tier Web Architecture

```mermaid
graph TB
    subgraph Edge
        CF[CloudFront CDN]
        WAF[AWS WAF]
    end
    subgraph VPC
        ALB[Application Load Balancer]
        subgraph "Public Subnet"
            NAT[NAT Gateway]
        end
        subgraph "Private Subnet"
            ECS[ECS/EKS Fargate]
            RDS[(RDS Multi-AZ)]
            REDIS[(ElastiCache)]
        end
    end
    S3[S3 Static Assets]
    CF --> WAF --> ALB
    CF --> S3
    ALB --> ECS
    ECS --> RDS
    ECS --> REDIS
    ECS --> NAT
```

## AWS Serverless Architecture

```mermaid
graph TB
    APIGW[API Gateway]
    LAMBDA[Lambda Functions]
    DDB[(DynamoDB)]
    S3[S3]
    SQS[SQS Queue]
    SNS[SNS Topics]
    APIGW --> LAMBDA
    LAMBDA --> DDB
    LAMBDA --> S3
    LAMBDA --> SQS
    SQS --> LAMBDA
    LAMBDA --> SNS
```

## Component Mapping by Cloud

| Component | AWS | GCP | Azure |
|-----------|-----|-----|-------|
| Compute | ECS/EKS/Lambda | GKE/Cloud Run | AKS/Functions |
| Database | RDS/Aurora | Cloud SQL | Azure SQL |
| Cache | ElastiCache | Memorystore | Azure Cache |
| Queue | SQS/SNS | Pub/Sub | Service Bus |
| Storage | S3 | Cloud Storage | Blob Storage |
| CDN | CloudFront | Cloud CDN | Azure CDN |
| Load Balancer | ALB/NLB | Cloud LB | App Gateway |

## Infrastructure Considerations

### Networking
- VPC with public/private subnets
- NAT Gateway for outbound from private
- Security groups per tier
- VPC peering for multi-region

### High Availability
- Multi-AZ deployment
- Auto-scaling groups
- Database read replicas
- Cross-region backup

### Security
- WAF at edge
- Private subnets for compute/data
- Secrets Manager for credentials
- KMS for encryption keys
- IAM least-privilege roles

### Cost Optimization
- Reserved instances for predictable load
- Spot instances for batch processing
- S3 lifecycle policies
- Right-sizing instances
